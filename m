Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873661;
	b=GUaJgzd3I/uIM92MMfH4gQJvhc22NnT/ev4aH/H6ccnOaQbntzdIyOBRuItOImpzjgcq
	 rNfn1YUphl9CErAYSa47HpCL+C9R1yyGfvhBTj73PrNjOsHVYxDyovd6xnC+sm8PZfCL4
	 NwEkwdzIMbNBOIQdG6MJSs/GElLNxbZEM/LL04kMizCxlT9RYO8fsY1Wf/HsqnqkYmtuK
	 XZs9o4TEz8JheXQWutD/uHhV2xUiM2y5giaRf8nxo0koF+lbuvidmUxFqBC1ytAdc9k8u
	 ZQBfXDY262tV+z4T1j6aHrhtJCBQEiw5XbDQJteu6xCSnEOnh/9/8nvA8KwqzrQB8TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=M3J+Vj7R76STAs8XXDj6PvSHXWx/vCrWA1y8FtReI6w=;
	b=Mm1PohvWN7mTiripfyzm549P53GkicLRCOLGYOxU1ON8PZXFBWlAet2AxcGZB+UuuWmS
	 P+RTVR9zOLQ/4V3hHNEwRRbs+zmVyUm9jq9a0qQrztivxG8xEuj5xgW+l2ddCsKXbO1n3
	 CSi8xPqiCH/Ok3Jp3bONzZIPM01osGf9yiS1A1hft+1A1EEfdFRkbiQji3bOkN4eQSYj/
	 rLCokzLV8S/0ULzETlyEY+yGTVBU5wXB7dksBPKysBa5Ft0AzCrQQz7Mn8iOaOPrUsgzW
	 rRh3FQqtn2BTvNMhzbJXZQiJhI1P0E+y7093Fo9F/xzimRxZD8kaXMtKIU9ElQiu6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=H3sLACdt;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093B4606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093B4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=H3sLACdt
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-53639b8903bso5807151cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796873660; x=1797478460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3J+Vj7R76STAs8XXDj6PvSHXWx/vCrWA1y8FtReI6w=;
        b=H3sLACdtQeg3EVAjA/Ehh9bXQi+8eWO7rljJv56nzWc+0VpT6eNKJdT/91BQLdZRNr
         OrOarknYX8ldYmMf1f6dTWWtH891+X1XRSeBqSEI9Q9CbL6s8pirV5pq9b5rPrTX4c60
         siMERmti7Tb8yFSjiMwRGDSh5Xvjuz0prvzRREsz2FAfujaXuDipBmoJssIG+r4kPOc2
         V26HHm31UCIB6zoU38IOfWNp/sAUC3a24ItgC6ThCXnKNww6a3tVeVBV7crOm5FSWqYZ
         wMWcNG0SsUUOIBX0Drvw+7yB3RjkdEJFDMimWjlVviAHIU0ZmXmn433tXRqGWk3guAcW
         H7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873660; x=1797478460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3J+Vj7R76STAs8XXDj6PvSHXWx/vCrWA1y8FtReI6w=;
        b=pa7nMW/DnJTv1BRpL4XkjMQJQBAqG/2cCBz0+aMryVkJgHkFpX6ql4a3OUuXWY7M7a
         6RcMd3fMXyBRlgJTv7C1DkHgSd3VHNRWiv7l0B2+4e7xEXG8gzIu3FcUCBkF2xGvMAK1
         jI7tW49x/SYE6ve0JfQTvJsahCbhDmZu8G+szWOPCaQ5h29QAKxGamUplMrgepepN/vB
         tI2KGYrukrV+quet9DP8aKQ0A/iqFuQD/OKCiYEspBfPqj9NUIaZGy3moWCv3mJq1k5L
         wahZNgknwXY5Rakm4Qj7VgmjS2lcg7SmtIKvE85oCUx6jzvzpUxhBAN3BbKGyaTfZSlQ
         CXZQ==
X-Gm-Message-State: APuU4Z+0wRXivtd81qzvfJatDhtGHmokAQtWpzUpaxtPxiFX1ZmwFw7x
	M4zKgmoqcgzsAtKT7pgxfo20c+VHDKGObLwHR2hs1Hwifze/01GDyejGZUDP78n7ixk=
X-Gm-Gg: AZFdTZcl1AsW+e82OM2zdKjyjOOXnDLYwSlyuCdCAodUEtIFrnfqdKAuLkQI3LvGawm
	OTUORWmlOYzEKI2fio79s9jZG9e49H/py8oVxAlFZvcaba2sCEao1xgSl5KdDv+oHtqKbcV49Od
	4LuTdLQ5f3KrVVjkuzhrcLJGe0wPlf876XevPlIoJanT1jlvY6/3D/LoZBvEWjYwfEIeUdDG2vZ
	xjQjnDz9vCLcuGNuDCjIDb/mv0OGFu1JyTr0a5sc+nvfJJSZ2aDDRTaRn/C6rY4cml+I1nMXua6
	X58xPzVmUChBwiZyZxFiQ1EqlaIXM8ZQF66Cxq2+h/1l30gV8LF9MXe8pd4NJCGpjvI/a/bktRR
	1A0I2wlJodcNSv9UsPq7HfgnlhMRtgb7cyoNo9lj+2Viq87KXQn2SB5OxrFWHC/Dfo1dsBXzbwU
	PEvYZ3S90zHYim0USBNQZCmLsyXK20347/PRzTttP/VTytyYQAnJ9re+nnMH3ijh9DLOguf6U5V
	ubSC149I5XqqStRmBaeZlc3scP6R8KOfRV+Lu1pcE/vI/ZUDbjz7AJrGn+mx/P9mSzYfMj9g4WX
	RHdCAmJpZjAbTn1BcmsbrON8dJFl+yVavlWTD/74Tnq2KX7YaKAf28mHP9IYrOmeP6YEXGu2r+n
	yeBZqAoGg7ZKqUAafRZaaUJ+XGO0r
X-Received: by 2002:ac8:574b:0:b0:55b:ad12:702a with SMTP id d75a77b69052e-55e8aa66162mr23642801cf.31.1796873659852;
        Wed, 09 Dec 2026 19:34:19 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31269a8sm32406826d6.10.2026.12.09.19.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:34:19 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: virtualization@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	mst@redhat.com,
	david@kernel.org,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com,
	hannes@cmpxchg.org,
	surenb@google.com,
	peterz@infradead.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com
Subject: [PATCH] virtio-balloon: extend stats with composition and psi
Date: Wed,  9 Dec 2026 22:34:14 -0500
Message-ID: <20261210033414.3591225-1-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When doing proactive ballooning to reduce the size of a guest, some
additional vmstat information is useful in deciding how much pressure
to exert on the VM and when the VM starts experiencing undesirable
behavior (memory and io pressure).

Add 11 new statistics tags to the existing balloon stats virtqueue
for improved balloon sizing decisions. Old hosts ignore unknown tags,
so no feature negotiation is required.

New memory composition stats (bytes):
  S_DIRTY:         dirty pages awaiting writeback
  S_WRITEBACK:     pages under active writeback
  S_ANON:          anonymous pages (for balloon ceiling calculation)
  S_INACTIVE_FILE: inactive file LRU (safely reclaimable subset of cache)
  S_SLAB_RECLAIM:  reclaimable slab memory

New workingset stats (counts):
  S_WS_REFAULT_A:  anon workingset refaults
  S_WS_REFAULT_F:  file workingset refaults

New PSI stats (microseconds, cumulative):
  S_PSI_MEM_SOME:  memory pressure (some stalled)
  S_PSI_MEM_FULL:  memory pressure (all stalled)
  S_PSI_IO_SOME:   IO pressure (some stalled)
  S_PSI_IO_FULL:   IO pressure (all stalled)

Export psi_system for module builds (CONFIG_VIRTIO_BALLOON=m with
CONFIG_PSI=y).

Link: https://lore.kernel.org/all/20260513165006.2790857-1-gourry@gourry.net/
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 drivers/virtio/virtio_balloon.c     | 33 +++++++++++++++++++++++++++++
 include/uapi/linux/virtio_balloon.h | 26 +++++++++++++++++++++--
 kernel/sched/psi.c                  |  1 +
 3 files changed, 58 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index b30a0ca26292..8b2dc68c46fe 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -19,6 +19,8 @@
 #include <linux/wait.h>
 #include <linux/mm.h>
 #include <linux/page_reporting.h>
+#include <linux/vmstat.h>
+#include <linux/psi.h>
 
 /*
  * Balloon device works in 4K page units.  So each page is pointed to by
@@ -417,6 +419,37 @@ static unsigned int update_balloon_stats(struct virtio_balloon *vb)
 	update_stat(vb, idx++, VIRTIO_BALLOON_S_CACHES,
 				pages_to_bytes(caches));
 
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_DIRTY,
+		    pages_to_bytes(global_node_page_state(NR_FILE_DIRTY)));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_WRITEBACK,
+		    pages_to_bytes(global_node_page_state(NR_WRITEBACK)));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_ANON,
+		    pages_to_bytes(global_node_page_state(NR_ANON_MAPPED)));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_INACTIVE_FILE,
+		    pages_to_bytes(global_node_page_state(NR_INACTIVE_FILE)));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_SLAB_RECLAIM,
+		    pages_to_bytes(
+			global_node_page_state_pages(NR_SLAB_RECLAIMABLE_B)));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_WS_REFAULT_A,
+		    global_node_page_state(WORKINGSET_REFAULT_ANON));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_WS_REFAULT_F,
+		    global_node_page_state(WORKINGSET_REFAULT_FILE));
+
+#ifdef CONFIG_PSI
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_MEM_SOME,
+		    div_u64(psi_system.total[PSI_AVGS][PSI_MEM_SOME],
+			    NSEC_PER_USEC));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_MEM_FULL,
+		    div_u64(psi_system.total[PSI_AVGS][PSI_MEM_FULL],
+			    NSEC_PER_USEC));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_IO_SOME,
+		    div_u64(psi_system.total[PSI_AVGS][PSI_IO_SOME],
+			    NSEC_PER_USEC));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_IO_FULL,
+		    div_u64(psi_system.total[PSI_AVGS][PSI_IO_FULL],
+			    NSEC_PER_USEC));
+#endif
+
 	return idx;
 }
 
diff --git a/include/uapi/linux/virtio_balloon.h b/include/uapi/linux/virtio_balloon.h
index ee35a372805d..37ec8a8466c4 100644
--- a/include/uapi/linux/virtio_balloon.h
+++ b/include/uapi/linux/virtio_balloon.h
@@ -77,7 +77,18 @@ struct virtio_balloon_config {
 #define VIRTIO_BALLOON_S_DIRECT_SCAN   13 /* Amount of memory scanned directly */
 #define VIRTIO_BALLOON_S_ASYNC_RECLAIM 14 /* Amount of memory reclaimed asynchronously */
 #define VIRTIO_BALLOON_S_DIRECT_RECLAIM 15 /* Amount of memory reclaimed directly */
-#define VIRTIO_BALLOON_S_NR       16
+#define VIRTIO_BALLOON_S_DIRTY	       16 /* Dirty pages (bytes) */
+#define VIRTIO_BALLOON_S_WRITEBACK     17 /* Pages under writeback (bytes) */
+#define VIRTIO_BALLOON_S_ANON	       18 /* Anonymous pages (bytes) */
+#define VIRTIO_BALLOON_S_INACTIVE_FILE 19 /* Inactive file LRU pages (bytes) */
+#define VIRTIO_BALLOON_S_SLAB_RECLAIM  20 /* Reclaimable slab (bytes) */
+#define VIRTIO_BALLOON_S_WS_REFAULT_A  21 /* Workingset refaults anon (count) */
+#define VIRTIO_BALLOON_S_WS_REFAULT_F  22 /* Workingset refaults file (count) */
+#define VIRTIO_BALLOON_S_PSI_MEM_SOME  23 /* PSI memory some total (us) */
+#define VIRTIO_BALLOON_S_PSI_MEM_FULL  24 /* PSI memory full total (us) */
+#define VIRTIO_BALLOON_S_PSI_IO_SOME   25 /* PSI IO some total (us) */
+#define VIRTIO_BALLOON_S_PSI_IO_FULL   26 /* PSI IO full total (us) */
+#define VIRTIO_BALLOON_S_NR	       27
 
 #define VIRTIO_BALLOON_S_NAMES_WITH_PREFIX(VIRTIO_BALLOON_S_NAMES_prefix) { \
 	VIRTIO_BALLOON_S_NAMES_prefix "swap-in", \
@@ -95,7 +106,18 @@ struct virtio_balloon_config {
 	VIRTIO_BALLOON_S_NAMES_prefix "async-scans", \
 	VIRTIO_BALLOON_S_NAMES_prefix "direct-scans", \
 	VIRTIO_BALLOON_S_NAMES_prefix "async-reclaims", \
-	VIRTIO_BALLOON_S_NAMES_prefix "direct-reclaims" \
+	VIRTIO_BALLOON_S_NAMES_prefix "direct-reclaims", \
+	VIRTIO_BALLOON_S_NAMES_prefix "dirty", \
+	VIRTIO_BALLOON_S_NAMES_prefix "writeback", \
+	VIRTIO_BALLOON_S_NAMES_prefix "anon-pages", \
+	VIRTIO_BALLOON_S_NAMES_prefix "inactive-file", \
+	VIRTIO_BALLOON_S_NAMES_prefix "slab-reclaimable", \
+	VIRTIO_BALLOON_S_NAMES_prefix "ws-refault-anon", \
+	VIRTIO_BALLOON_S_NAMES_prefix "ws-refault-file", \
+	VIRTIO_BALLOON_S_NAMES_prefix "psi-mem-some-us", \
+	VIRTIO_BALLOON_S_NAMES_prefix "psi-mem-full-us", \
+	VIRTIO_BALLOON_S_NAMES_prefix "psi-io-some-us", \
+	VIRTIO_BALLOON_S_NAMES_prefix "psi-io-full-us" \
 }
 
 #define VIRTIO_BALLOON_S_NAMES VIRTIO_BALLOON_S_NAMES_WITH_PREFIX("")
diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index 7c5381423334..117b62bf60b5 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -175,6 +175,7 @@ static DEFINE_PER_CPU(struct psi_group_cpu, system_group_pcpu);
 struct psi_group psi_system = {
 	.pcpu = &system_group_pcpu,
 };
+EXPORT_SYMBOL_GPL(psi_system);
 
 static DEFINE_PER_CPU(seqcount_t, psi_seq) = SEQCNT_ZERO(psi_seq);
 
-- 
2.56.1

