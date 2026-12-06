Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559484;
	b=fdqcYeW2rjbGya6YwPiqo1hq14qlPJBh6lu2EEReK2OC0VC3Xflbi+D1QEMcgdP35SLZ
	 wPObRwmVEpVh72r6sgJwjgoRmfsFh8PCEjCKJRU+tYmua82x0qkjsEg8jJnYhYZZpJecr
	 rOUFrGbI5ae0wl6IhLls2Ab6WylO6q4tATgXFHVO6an0dOLTJmHOxKav0ZKzLtJ2lso8v
	 N0U9rwE5LbV1uAt8GQ+stKvCTKlRWmOdIGePIS+YEQZYxjaa6lAJNFXWGd3CrmTzL8n2W
	 5TnXpcLW4E4ao17vFb4TkedVzg2sLfxy/lTz1r9MSeMyWm2A6kpgPZuYM/BnEvs06hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559484;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=Ww1g5Wbn0ueY4+ehdDDe9DBQFotttS+EsRJoxUUPhhE=;
	b=GlGpmTTQrjmo6Qy5npWpLaq2d4Au+Eac0uJjQfAOZIami5Ht6TkZw16eld9w8yUyOIwC
	 U5CuF0SYoXqxbn+CFMe9k+nGzuRjekX+zKLZudK5SUrjoeGE3Ni+TDrTmJZhY6GX5d94p
	 +o1vPCUf0ye0nkZ1UhNb0bCnqQtuayw4iqJzpSUkSAYaZOYZTwGrGaE6sZLGQiFKeXB5y
	 6/JJYrx9ZfOX3+uJCHkD8y6BACgTRwzgiPqpEAsmbyq/ZvH3+x8D+n3yenJnPwcUe3c5v
	 m7FNQFTUa9rvEF0UvWSH/9LZ/pQ3oxLeomBWKZU5vYf9glj2tThIR218ImttGR0kkRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vF+KThmH;
	arc=none smtp.remote-ip=91.218.175.129
Received: from mta0.migadu.com (out-129.mta0.migadu.com [91.218.175.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937A0606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vF+KThmH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lyyCLrE6fWbqm+soUaC60nhTpiWCk9FMqAYar386TPc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796559480; v=1; x=1797164280;
 b=vF+KThmHy7A2tT2HxVi+cpzkB5hYLCDTiThNvQY/eBpiu7EpzFLa0j1gxvy2FfMxiClvfgK5
 ai7yMW/xZc6poBl8n6jq0zaj+h2wK+GtZKKoFwfLWd0a4NJm6y7i6wwCjlrmi94s8iAwLQ3r22s
 a+NPN2794AofsMbQPCvePva0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id daf98e628f432fe5;
	Sun, 06 Dec 2026 12:18:00 +0000
X-Mizu-Trace-ID: daf98e628f432fe5
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 07:17:53 -0500
Subject: [PATCH] selftests/mm: allocate the charge_reserved_hugetlb pool on
 node 0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
X-B4-Tracking: v=1; b=H4sIAHBSFWsC/x2NwQqDMBAFf0X23IUkqFV/pfRQzVMXNEo2lYL47
 4Ye5zAzJymiQKkrToo4RGULGeyjoGH+hAksPjM542rrTM2j/FixjAmalNeV5++EtPQc9fAcNg/
 Dti37shnMs3KWcmmPyNr/8npf1w10EOJEdQAAAA==
To: Andrew Morton <akpm@linux-foundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Kurt Lin <lylin1023@gmail.com>, Mina Almasry <almasrymina@google.com>, 
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

setup_cgroup() restricts each test cgroup to CPU 0 and memory node 0
when the cpuset controller is enabled in the parent cgroup, while
run_test() and run_multiple_cgroup_test() size the pool through
/proc/sys/vm/nr_hugepages.

The global count spreads the pages over all nodes, and a reservation
made from a task confined to node 0 can only count the free pages there.
With 8 nodes, the 10 pages of the first case end up 1 or 2 per node, so
the 5 page reservation fails and the test stops:

  # write_to_hugetlbfs: Error mapping the file: Cannot allocate memory
  # ERROR: timeout waiting for /sys/fs/cgroup/hugetlb_cgroup_test/hugetlb.2MB.rsvd.current to become '10485760'
  # expected (10485760) != actual (0): Reserved memory not charged to reservation usage.
  not ok 9 charge_reserved_hugetlb.sh -cgroup-v2 # exit=1

Size the pool through the node 0 sysfs file instead, and fall back to
the global count where it does not exist.

Fixes: 29750f71a9b4 ("hugetlb_cgroup: add hugetlb_cgroup reservation tests")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 65065b1377b24..4f50b8dddf5ec 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -112,6 +112,19 @@ else
         MB_DISPLAY=$MB
 fi
 
+# setup_cgroup() restricts the test cgroups to node 0, so take the pool from
+# there: the global count spreads it over all nodes.
+function set_nr_hugepages() {
+  local node0=/sys/devices/system/node/node0/hugepages
+  node0+=/hugepages-$((MB * 1024))kB/nr_hugepages
+
+  if [[ -w $node0 ]]; then
+    echo "$1" >$node0
+  else
+    echo "$1" >/proc/sys/vm/nr_hugepages
+  fi
+}
+
 function setup_cgroup() {
   local name="$1"
   local cgroup_limit="$2"
@@ -317,7 +330,7 @@ function run_test() {
   oom_killed=0
 
   echo nr hugepages = "$nr_hugepages"
-  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
+  set_nr_hugepages "$nr_hugepages"
 
   setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
 
@@ -372,7 +385,7 @@ function run_multiple_cgroup_test() {
   oom_killed2=0
 
   echo nr hugepages = "$nr_hugepages"
-  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
+  set_nr_hugepages "$nr_hugepages"
 
   setup_cgroup "hugetlb_cgroup_test1" "$cgroup_limit1" "$reservation_limit1"
   setup_cgroup "hugetlb_cgroup_test2" "$cgroup_limit2" "$reservation_limit2"

---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261206-fix-selftests-mm-hugetlb-rsvd-node0-194b48c07521

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

