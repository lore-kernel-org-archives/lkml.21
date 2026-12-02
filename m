Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181681;
	b=zVPMHMcCid36OUq2AS9j2w+BnzG80bajHjU1QOeL4NKaJnG0+mtC2NEVxKicR+yMOo01
	 2Ze5SjfchqHh1SR49HNuYxHOaPBXMnNITMwjR4DT8v/py3lEZSdaXuovVdGmL7MWonIR9
	 tQbKr7J8PyIv//HngUTZXcRsWeBe/nwRxMykVRnttj/oooaZcQI36XLqIuaRbSLdarGz0
	 Sbuj3sgWHw/qDetwXwd/DHIhR2rXM243o6pyxgX0Nkckm7iyGCPnYBhYgjczRQWKG2Pho
	 SZCCpI2GQo/txgjtqGKi+DhKetbzsnAfdovjHaLLDdEfJDo7wzoKDiaZThSsOeK6s2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gbX+/kqUJBUNyfqJi51hsQtt5GjYC7b2SMRW3VIlYxw=;
	b=iqgBfuc1N0mPwYopp8gBsJPVJL4vvnCTiKd6+JW7x/27JFRg/7PVFz6Y96HxB9qFVDgD
	 jcuiiwuqGnOStfeUcCAnAiluoUBRDEalD407uWNUcnwgC4OZL976KDNR/GdgXdadH4zab
	 06nXIK6PeOkjtrQB//yOhsxecl7gk30YGs5jyWvphwJi7a/zxdpb/U7EH5qCpSL4eTJow
	 nMvWfrpYIVo2nj62TkgXhEML69uq1iGe2+ULk0Ehtt1zBKlx4jYDqTRoW3ktD3GT0CFtS
	 ZEoPs5LI9FF6ri1YOHO0pDYPAHPjhQeC9ghEp+JleYJzz83vpKo8+0V7aUfMRyfZ+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EW5o4D15;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F386606A6B2
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F386606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EW5o4D15
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso153559835e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181661; x=1796786461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbX+/kqUJBUNyfqJi51hsQtt5GjYC7b2SMRW3VIlYxw=;
        b=EW5o4D15zcIniwioncAyFwlFoGyJ3+r6WfrSlzrz9YEwiW8dYwrTal+TSBWTBseQv/
         iu65Ho6DjpD5WArLEKDZaTsc+GA72XVreWWqVGTmtJDCDF6ODkbe5ZRWxqxc4bY/dvK+
         aHfS+e/r4DuENgVH1BNW/kwkULQthB2cDnIWKqLgnQ4JJIB/fZsiCl21UFroSVdeIHJD
         Pe1YlxnBrTuC8dc7Uc+bKh/rliT3iTNr5iMPYa3Kc7iGjXgC33SHECvQHbjUvujWpQyp
         Q6IT+ZqlYbzT+7ETPZCaBYR7kGAu8miKDKXHJvKL7VjqwlNqI+qlodHVqb1dwM/L9KhN
         vwXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181661; x=1796786461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gbX+/kqUJBUNyfqJi51hsQtt5GjYC7b2SMRW3VIlYxw=;
        b=nWD/cbW0JjPXCv31yWIomc2tTjI/4CDDRkGVed1WtXtFlYyPh51h7DuHqJygSkFdCC
         LLEy45ql8y61rlz6EoFG8S6je+8X0ZfPOyec3K6bki8+xEH8g2t30cQ18iuB76/RQUUB
         vXt+jdRoE2RcmziRerqlObv1Htu1KwchAehXtuVsgrreJgXzLpZb12q+boUQgPkcCqsS
         3BDiKkAEmLkXeEnjKa3iLfn47mPsQPoufakSDEXqPolhBRsToVQG8ccx2AsKs7cGkYfL
         7w+J4swnzL0zvaa9UlJsnYCtk31xBeufGPUveqgPj5YejVUt5DPa5u0abbsG5gbt93ey
         kjOg==
X-Gm-Message-State: APuU4Z+Fgq9czid1Tc1BE0ckICLg+V7fFk52Te6rryv9OyzYjDqDEwPt
	0/qAeOZ/pgD1Sf2qFUZLIsosLYu3br2y72hhvmrei7QykxcnKaLAnhXLoznVaXnBX6L4LNJQ
X-Gm-Gg: AZFdTZfS7kmnhzbKBUL9rmAC7WgpZ4vPx9EVkSL9ZxkphWXKRs67uT1q+5BOgcmKe20
	PXoAZXXPsX8ABD1f6Vfv1KwR2Tk97wDWrpKIpt28sboPIJwkaAZf3JXtC9K6MkiLgNh8OCmhZSc
	fUmXZ5ktTRmLczS/fwL9nCtGAfsa2uMOPVvpajFc08CpvnWX0vOa4ZO0AGhP2gaYutQVi/LlS6A
	dvmwfLv+C0sxVBKzr7RrQJrMOTUasXunX+2dD+V9w2E/WDhpR60KopFgFSQvAc+odVS0o0M3LzK
	/w8hhTxSBWCvpGDoo4VnLek0lek0gS0OcorS/EOz8ARpsKWFqk8+4NFop0qBFp6x8+8R/OJMxU2
	WgwHS8lvbZMJW6yMhQ75PqaVvtV8EArmH8i3I4cygqQNqwXMxs+STlXQfPjyjANuoFXmSIQHwUk
	Pn+5yHfAnGzV1e+m/pZbrupZ5Ngr9B34/vHfTkKk8fBXDONb+wkgPkXaFdnkPNM4NKEjtRgcsOq
	zXDzrdWmQaIp5MsfHdkVPGfjbWvnpiL0MJNAEVmCaOCBuXwP2k0L9iC1FsNFGozjmbddhmjN0VR
	JAFrDt3XNduuJBUfGYKKWFxb++9b2F2I9nLWcA==
X-Received: by 2002:a05:600c:6219:b0:4a1:d087:f6ab with SMTP id 5b1f17b1804b1-4bb8880badfmr755390265e9.18.1796181660611;
        Tue, 01 Dec 2026 19:21:00 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm571874835e9.4.2026.12.01.19.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:21:00 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [RFC PATCH v2 5/5] RDMA: Avoid compile-time PAGE_SIZE in FRMR pools, IPoIB and uverbs
Date: Wed,  2 Dec 2026 03:17:41 +0000
Message-ID: <20261202032044.1705331-6-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant. Enum values, array sizes and BUILD_BUG_ON() need
one.

FRMR pools: make handles[] in struct frmr_handles_page a flexible array
and allocate a full PAGE_SIZE for each page structure, so that
NUM_HANDLES_PER_PAGE is evaluated at run time.

IPoIB: IPOIB_CM_HEAD_SIZE and IPOIB_CM_RX_SG move out of the enum into
macros. Add IPOIB_CM_RX_SG_MAX and IPOIB_CM_HEAD_SIZE_MIN, based on
PAGE_SIZE_MIN, and use the former for the mapping and rx_sge arrays and
the matching function arguments, and the latter in the copybreak
BUILD_BUG_ON().

uverbs: use PAGE_SIZE_MIN in the attribute length BUILD_BUG_ON_ZERO()
in include/rdma/uverbs_ioctl.h.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/infiniband/core/frmr_pools.c      |  2 +-
 drivers/infiniband/core/frmr_pools.h      |  2 +-
 drivers/infiniband/ulp/ipoib/ipoib.h      | 13 +++++++++----
 drivers/infiniband/ulp/ipoib/ipoib_cm.c   |  8 ++++----
 drivers/infiniband/ulp/ipoib/ipoib_main.c |  2 +-
 include/rdma/uverbs_ioctl.h               |  2 +-
 6 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/drivers/infiniband/core/frmr_pools.c b/drivers/infiniband/core/frmr_pools.c
index 4af36dc8cf38..8412a1693318 100644
--- a/drivers/infiniband/core/frmr_pools.c
+++ b/drivers/infiniband/core/frmr_pools.c
@@ -20,7 +20,7 @@ static int push_handle_to_queue_locked(struct frmr_queue *queue, u32 handle)
 	struct frmr_handles_page *page;
 
 	if (queue->ci >= queue->num_pages * NUM_HANDLES_PER_PAGE) {
-		page = kzalloc_obj(*page, GFP_ATOMIC);
+		page = kzalloc(PAGE_SIZE, GFP_ATOMIC);
 		if (!page)
 			return -ENOMEM;
 		queue->num_pages++;
diff --git a/drivers/infiniband/core/frmr_pools.h b/drivers/infiniband/core/frmr_pools.h
index 67e1402169ae..b714ecaa4816 100644
--- a/drivers/infiniband/core/frmr_pools.h
+++ b/drivers/infiniband/core/frmr_pools.h
@@ -18,7 +18,7 @@
 
 struct frmr_handles_page {
 	struct list_head list;
-	u32 handles[NUM_HANDLES_PER_PAGE];
+	u32 handles[];
 };
 
 /* FRMR queue holds a list of frmr_handles_page.
diff --git a/drivers/infiniband/ulp/ipoib/ipoib.h b/drivers/infiniband/ulp/ipoib/ipoib.h
index 143e03b64902..34a19e96d0a0 100644
--- a/drivers/infiniband/ulp/ipoib/ipoib.h
+++ b/drivers/infiniband/ulp/ipoib/ipoib.h
@@ -70,8 +70,6 @@ enum {
 
 	IPOIB_CM_MTU		  = 0x10000 - 0x10, /* padding to align header to 16 */
 	IPOIB_CM_BUF_SIZE	  = IPOIB_CM_MTU  + IPOIB_ENCAP_LEN,
-	IPOIB_CM_HEAD_SIZE	  = IPOIB_CM_BUF_SIZE % PAGE_SIZE,
-	IPOIB_CM_RX_SG		  = ALIGN(IPOIB_CM_BUF_SIZE, PAGE_SIZE) / PAGE_SIZE,
 	IPOIB_RX_RING_SIZE	  = 256,
 	IPOIB_TX_RING_SIZE	  = 128,
 	IPOIB_MAX_QUEUE_SIZE	  = 8192,
@@ -118,6 +116,13 @@ enum {
 	IPOIB_RTNL_CHILD	  = 2,
 };
 
+#define IPOIB_CM_HEAD_SIZE	((int)(IPOIB_CM_BUF_SIZE % PAGE_SIZE))
+#define IPOIB_CM_HEAD_SIZE_MIN	((int)(IPOIB_CM_BUF_SIZE % PAGE_SIZE_MIN))
+#define IPOIB_CM_RX_SG		\
+	((unsigned int)(ALIGN(IPOIB_CM_BUF_SIZE, PAGE_SIZE) / PAGE_SIZE))
+#define IPOIB_CM_RX_SG_MAX	\
+	((int)(ALIGN(IPOIB_CM_BUF_SIZE, PAGE_SIZE_MIN) / PAGE_SIZE_MIN))
+
 #define	IPOIB_OP_RECV   (1ul << 31)
 #ifdef CONFIG_INFINIBAND_IPOIB_CM
 #define	IPOIB_OP_CM     (1ul << 30)
@@ -259,7 +264,7 @@ struct ipoib_cm_tx {
 
 struct ipoib_cm_rx_buf {
 	struct sk_buff *skb;
-	u64 mapping[IPOIB_CM_RX_SG];
+	u64 mapping[IPOIB_CM_RX_SG_MAX];
 };
 
 struct ipoib_cm_dev_priv {
@@ -280,7 +285,7 @@ struct ipoib_cm_dev_priv {
 	struct list_head	start_list;
 	struct list_head	reap_list;
 	struct ib_wc		ibwc[IPOIB_NUM_WC];
-	struct ib_sge		rx_sge[IPOIB_CM_RX_SG];
+	struct ib_sge		rx_sge[IPOIB_CM_RX_SG_MAX];
 	struct ib_recv_wr       rx_wr;
 	int			nonsrq_conn_qp;
 	int			max_cm_mtu;
diff --git a/drivers/infiniband/ulp/ipoib/ipoib_cm.c b/drivers/infiniband/ulp/ipoib/ipoib_cm.c
index ed0592898384..314f9de684e3 100644
--- a/drivers/infiniband/ulp/ipoib/ipoib_cm.c
+++ b/drivers/infiniband/ulp/ipoib/ipoib_cm.c
@@ -81,7 +81,7 @@ static int ipoib_cm_tx_handler(struct ib_cm_id *cm_id,
 			       const struct ib_cm_event *event);
 
 static void ipoib_cm_dma_unmap_rx(struct ipoib_dev_priv *priv, int frags,
-				  u64 mapping[IPOIB_CM_RX_SG])
+				  u64 mapping[IPOIB_CM_RX_SG_MAX])
 {
 	int i;
 
@@ -141,7 +141,7 @@ static int ipoib_cm_post_receive_nonsrq(struct net_device *dev,
 static struct sk_buff *ipoib_cm_alloc_rx_skb(struct net_device *dev,
 					     struct ipoib_cm_rx_buf *rx_ring,
 					     int id, int frags,
-					     u64 mapping[IPOIB_CM_RX_SG],
+					     u64 mapping[IPOIB_CM_RX_SG_MAX],
 					     gfp_t gfp)
 {
 	struct ipoib_dev_priv *priv = ipoib_priv(dev);
@@ -350,7 +350,7 @@ static int ipoib_cm_nonsrq_init_rx(struct net_device *dev, struct ib_cm_id *cm_i
 	struct ipoib_dev_priv *priv = ipoib_priv(dev);
 	struct {
 		struct ib_recv_wr wr;
-		struct ib_sge sge[IPOIB_CM_RX_SG];
+		struct ib_sge sge[IPOIB_CM_RX_SG_MAX];
 	} *t;
 	int ret;
 	int i;
@@ -565,7 +565,7 @@ void ipoib_cm_handle_rx_wc(struct net_device *dev, struct ib_wc *wc)
 	struct sk_buff *skb, *newskb;
 	struct ipoib_cm_rx *p;
 	unsigned long flags;
-	u64 mapping[IPOIB_CM_RX_SG];
+	u64 mapping[IPOIB_CM_RX_SG_MAX];
 	int frags;
 	int has_srq;
 	struct sk_buff *small_skb;
diff --git a/drivers/infiniband/ulp/ipoib/ipoib_main.c b/drivers/infiniband/ulp/ipoib/ipoib_main.c
index d1e1c5c89dad..a51d1c43f628 100644
--- a/drivers/infiniband/ulp/ipoib/ipoib_main.c
+++ b/drivers/infiniband/ulp/ipoib/ipoib_main.c
@@ -2760,7 +2760,7 @@ static int __init ipoib_init_module(void)
 	 * When copying small received packets, we only copy from the
 	 * linear data part of the SKB, so we rely on this condition.
 	 */
-	BUILD_BUG_ON(IPOIB_CM_COPYBREAK > IPOIB_CM_HEAD_SIZE);
+	BUILD_BUG_ON(IPOIB_CM_COPYBREAK > IPOIB_CM_HEAD_SIZE_MIN);
 
 	ipoib_register_debugfs();
 
diff --git a/include/rdma/uverbs_ioctl.h b/include/rdma/uverbs_ioctl.h
index 1aaaadb8daf6..e6b5aa88571f 100644
--- a/include/rdma/uverbs_ioctl.h
+++ b/include/rdma/uverbs_ioctl.h
@@ -489,7 +489,7 @@ struct uapi_definition {
 		.id = (_attr_id) +                                             \
 		      BUILD_BUG_ON_ZERO((_min_len) == 0 ||                     \
 					(_max_len) >                           \
-						PAGE_SIZE / sizeof(void *) ||  \
+						PAGE_SIZE_MIN / sizeof(void *) || \
 					(_min_len) > (_max_len) ||             \
 					(_access) == UVERBS_ACCESS_NEW ||      \
 					(_access) == UVERBS_ACCESS_DESTROY),   \
