Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244959;
	b=LWIWW0XZ5YMV6CCiPeQcnRMTwUx6WxtlqCOVjk/Fr2ImP7H9+rc6Q62b0FYuxCzkK73Z
	 SRsK48KdCXoJ1+xvwtPyc/5L/rgo62iNnEVKmFyMOqM91cbDCfU920xhJpU/4Jq0E1KwS
	 Q3zQwP+CaXtXq+3tnAIMjYzE2yaAmZ9JSdK+WTd/CW5r2y8kigTHGjbylpje9McXY3NSZ
	 24rUKIkXib1+nTVRreVhG/vGG5jmbLM0jW/D/J+LGyPWUfWIMsea1nNO3xWUh3/u8W4k6
	 MKAo3mSehD2Q7pUKVTlrFITKgvhkLionDU7WvLKCPOlzY3s5fkjY5aObDBaDGSWpXFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IKolk7MsQGnN1VLpZ+WbQU2fvf1AFy8tP/nAQUZ4kNQ=;
	b=rVcQYaZpzhg7lRpJMhZNBsEdeWlj1MqbAefNzHJe+vYmcqqqd3nJ3NrxuQtVb8obtbiq
	 pQJBBaZudFjgZOrvoMeRdh0lyvIxKk8PpBwAyZYbJuCv4p+c2fP3TLiYuWxW2RCFpHjHg
	 IY7g1lr84qIKLeXGBVsEhRSCeSKeusjrZOkkLHcl0f8UtRelaXJw7myq4gaiv6DjN/xHU
	 gIMgGpnxk0TrU0MbBlaKDsLX0Ss0dd1wP54v2XKGbLTclIIJSaRzdwfp0gVfQTUGRRHVD
	 tcN1Behv91EKPHf902z5ctpk7/z7Hwx7ykGTBQ/+KXmZCyHYbI2w++C3UOdUPCfb7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVUGHe7D;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C30606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVUGHe7D
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so4071399a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244958; x=1797849758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IKolk7MsQGnN1VLpZ+WbQU2fvf1AFy8tP/nAQUZ4kNQ=;
        b=WVUGHe7DYMs+DLpcNiX0btz0FqKN66nLSKZr1mZxSvrCWqVeSUoES+Rmb2dgKSkwtF
         Ac2RrdsUv3iOfzkU5JhrXPYPEyzWqvN49u4DGtie+5sOYt4N5FecizBtC2JjI29sFmV+
         RCgHXXO0pDTf+Vkaxlae0PYt4297D5mAMSCzog9aAtrauX0d2Ns9hJGjqhkymgKCjPoF
         Qj8Vp31+n3//UoRzybrQb2NSiUa0Vttzd5jidTOuYzDDjO5o/sjQPiB4EEPUuYAJNA6A
         g2c9lms6h60iK7+VJhgX8lp9qvQXZumjNaZOga+yiRPVUfHbWOXK1hO58PejLCm5iPX0
         q8vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244958; x=1797849758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IKolk7MsQGnN1VLpZ+WbQU2fvf1AFy8tP/nAQUZ4kNQ=;
        b=Icvusi3KMdPy9uareTxmc8JAjBGcGGsd2fMwv4XIl/MuLp/nJ50uayAgdMXk1YnCzh
         qkvO7kz4PHoRGQciQ92gXniGcX5QKMpj/rNkDtNBd6t+RrVZkLyNKOHOCUh/SBRKiud7
         2mj3CXDV1Dd7aI5L80UWtZcjHwyzW2iaNIjBksL1xwt8QdMmFn0YzlraJ5LgAPGXQptU
         ZiS1hwkG2w5nFE1l0KylyhNFzea2NYFigHzrlQ3WGY5/wzkapZbL1p1Kpi+2mPqCr5fn
         hP2uDOyTKYSj1pYirrSfRSQ1WdjtFUweonZX9owwizyIhh1JDdYBAhPhMAIP3Wlb5yvG
         ez/A==
X-Forwarded-Encrypted: i=1; AL+hErEUN8bh7oRL98y5oo6WmvBGtpnih0xzC7xydcI2IsGdEqFPvG0Q6DaM6V4+15ZQnvbRppicoeJ/FrZVFN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uErV4aIZ+Zb5O1uEheXLSvJpEX5upPEIFq+y9q0M9X60TqpfP5k
	wEjCJtfiLvaHTs0K0BVREaX/en7sATPJIHsxwl8H4hys20PJjwWZWxLXG6jDS8ZW3kzbXw==
X-Gm-Gg: AZFdTZfCExeUvmgN3IGkT5nKOyoGl2DWSMx90G7mpgVO96LdyccFj4Dz125wfzPtNE0
	PgWNomd2IAwfkZi3L/LwixnUrSYy6FzCdec9I5UUPPkgz5DgfsHQ9PU+B8edWaaFQLaGv9SOVOi
	snKRBSvm7YUXX+baAc3LUnb9TamxqaMuqg2X2PRAnYWIw9RcM1fRL4TgMCdoIuBs/GS81mAyltA
	NKarUrx5jkv9Ugyl/VgKF1hNI9kAbtg4X/rFb8+54VvymRmYDXcCoeNDoD908zkzl3povgi5kcV
	dJcCluKYs8MMa4uSuthGkjMUs4r/jHvS8qPFEd12Ut4xXIPw6fB8KF1aKubxeO3p1QU6SmIxM3u
	n31KYn5xj9LFr6pCuJgz/1KwavL//E+tzTwX/Z0mc0bD6Oo375ncY9HDhX+UCV2PuBuaNEaMeO9
	SmpmLeSAtGsPKmxwxngC3P5gI0FpDnSMBPuvnehSv71gs1rHTLR+Gh76yPEpTtyALJCfTVc9WfA
	8qdi71DKa5Wz6SqxmgKo0WxeGFMfcoG8p7LZ3DJpyALRRc+INCcfzC9NjxHWqRaAOVlUe/PUN2/
	V+fEAYMt5tuAL5NQ/+FS2MlW4cfpJLNvTkir9ziwPK4tuQ3E6gxc3pBoB7jnZC24HdkksTR6Yna
	x1C/QO5Ws2H9ZaJOg7Q==
X-Received: by 2002:a05:6402:ce49:20b0:6c1:e2d9:c7ab with SMTP id 4fb4d7f45d1cf-6c36ca4adaemr1779304a12.30.1797244957490;
        Mon, 14 Dec 2026 02:42:37 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0f6d5sm1825971a12.24.2026.12.14.02.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:42:37 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSv4.1/filelayout: Validate stripe indices before truncation
Date: Mon, 14 Dec 2026 18:42:29 +0800
Message-ID: <20261214104229.215486-1-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Haibo Zeng <coderzeng@gmail.com>

nfs4_fl_alloc_deviceid_node() stores each 32-bit XDR stripe index from
nfsv4_1_file_layout_ds_addr4 into u8 *indexp before updating u8
max_stripe_index. A wire index >= 256 whose low 8 bits are less than
the multipath list count num (such as 256 when num == 1) wraps modulo
256 and passes the max_stripe_index >= num check from RFC 8881 Section
13.3. Also, cnt == 0 is accepted when num >= 1 and inserts a deviceid
node with stripe_count == 0 and a ZERO_SIZE_PTR stripe_indices array
into the deviceid cache until a later layout check fails.

Widen max_stripe_index to u32 and update it from the decoded 32-bit
index before narrowing into stripe_indices[], and reject cnt == 0.

Found by static analysis (Invar Verifier).

Fixes: 16b374ca439f ("NFSv4.1: pnfs: filelayout: add driver's LAYOUTGET and GETDEVICEINFO infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Verification summary:
  Entry:    nfs4_fl_alloc_deviceid_node() (fs/nfs/filelayout/filelayoutdev.c:75)
  Property: stripe_count > 0 (do_div at :220) and 32-bit wire stripe_idx < ds_num
  Path:     u32 index >= 256 truncated to u8 *indexp (:115) -> max_stripe_index < num (:135)

Tested on 7.4.0-rc6 in QEMU: (idx=256, ds_num=1), (idx=256, ds_num=256),
(idx=UINT32_MAX, ds_num=256), and (cnt=0, ds_num=1) were accepted before
and now return NULL. Valid boundary inputs (idx=255, ds_num=256) and
(cnt=1023, ds_num=256) still succeed, and ds_num=0 continues to return
NULL.

 fs/nfs/filelayout/filelayoutdev.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/nfs/filelayout/filelayoutdev.c b/fs/nfs/filelayout/filelayoutdev.c
index 5995f32f0..41540d317 100644
--- a/fs/nfs/filelayout/filelayoutdev.c
+++ b/fs/nfs/filelayout/filelayoutdev.c
@@ -69,7 +69,7 @@ nfs4_fl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	u8 *indexp;
 	__be32 *p;
 	u8 *stripe_indices;
-	u8 max_stripe_index;
+	u32 max_stripe_index;
 	struct nfs4_file_layout_dsaddr *dsaddr = NULL;
 	struct xdr_stream stream;
 	struct xdr_buf buf;
@@ -93,6 +93,8 @@ nfs4_fl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 
 	cnt = be32_to_cpup(p);
 	dprintk("%s stripe count  %d\n", __func__, cnt);
+	if (cnt == 0)
+		goto out_err_free_scratch;
 	if (cnt > NFS4_PNFS_MAX_STRIPE_CNT) {
 		printk(KERN_WARNING "NFS: %s: stripe count %d greater than "
 		       "supported maximum %d\n", __func__,
@@ -112,9 +114,10 @@ nfs4_fl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	indexp = &stripe_indices[0];
 	max_stripe_index = 0;
 	for (i = 0; i < cnt; i++) {
-		*indexp = be32_to_cpup(p++);
-		max_stripe_index = max(max_stripe_index, *indexp);
-		indexp++;
+		u32 idx = be32_to_cpup(p++);
+
+		max_stripe_index = max(max_stripe_index, idx);
+		*indexp++ = idx;
 	}
 
 	/* Check the multipath list count */

base-commit: ba92c8e1771d5abde20da68570e7a5b1a2c63f1f
-- 
2.43.0

