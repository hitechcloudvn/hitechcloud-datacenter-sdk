// Example: credentials come from HITECHCLOUD_TOKEN.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-datacenter-kotlin:0.3.0.
package vn.hitechcloud.kotlin.datacenter.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.datacenter.ApiException
import vn.hitechcloud.kotlin.datacenter.Datacenter

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Datacenter()
        try {
            val result = client.services.service()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
