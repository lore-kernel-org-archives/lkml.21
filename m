Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935136;
	b=DcGLaGSpSjy89iEr233a/1jrLpCFcUp/zgnnAOhFyIKLDQoumP1PI4mP7uht5DwI+kmO
	 MybfLgTvHH313I+zs02ywRlYDXMg3AQMWWF2RpRrkQZJhiTgkgmDLgUVPjejbByT1HlU4
	 O332Y3KcwBnJRThHcKPmb3YN/TnKFv66fYASY+F94QG7D/JW+MjAJoKshfZJFSF1+NoPl
	 sRDROBDjynvVoX1Oesfv3NbWpUSThVI5WgTleSOvQHFeRknpG72xesc+tcehlnNikqMjA
	 AVKJ4PIm/hNqVk3rKr787mPvcPZKVysUbULHdBwDEWkwUI1z3B+/36XkwwX27AKkncA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rByJaDdWPPvgL2ZbEOzSOLZrgUzfw/Iq4DVG8OnWpBI=;
	b=Yi55UXwlZUDUP72/t6oQAxgwvaiNoSy/uWBvXPCSOBzWn9pwCR92M92RdV9yyaC4WgMK
	 SgmFPxKRzcblhF09xg64C4GeqMj9DmUn1N3vRhM9jnJLtyita3Rj1EsjkU3KQCZzJYfBp
	 H7NGjtQCg0l6wsb/lJtgXBcoMH0+1A+LipDliVy5Ne7Rc82Slt4hBWmD3ybyRWvG/RkRr
	 NnQ6FYAxK+xz6ovFNUnz88fgrRorYTxOdipvI65P3L665HZSP2HeTCOy4Cs8ejmmMTyqK
	 U6ynXsKLVhQcEHjLMCG3/cdjhaZOoxMzgR6o5arLC3cgIxfwuu2MPSJ8fSnmR/JD1Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEAjmBTN;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51087606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51087606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEAjmBTN
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so402733a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935136; x=1798539936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rByJaDdWPPvgL2ZbEOzSOLZrgUzfw/Iq4DVG8OnWpBI=;
        b=YEAjmBTNFXu+/YHKL4w29YwQpH9fNUuUpkAdQgb3kuK5SkMrWyaPBj4pQpPAa2yQSh
         YSpMEJP+4ZxYIqKZqx3QOfQnJ8LkW7QPTxQjMDuk7l6V2+oj9vnD+DaKF7RW2ToMJ1bw
         XcI9iLe/3/IoJdQbM22H7EGPoybR29k8ErYLVS3M2s3e0slWrYkvsA9FWZb0TAE5s3kQ
         mFqhEmeCGF3JGB8Efs/Be8CoF7IifB2Zzf8u1isIeyxo05UYI0+JK3TH9SJ25u3UEKJY
         vRL6anVxIOkahWe/k87dJm82IeEA2tl9Z+I98DSqncPSQhTd3UCMXmO6bvclHoMQhV1B
         8pSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935136; x=1798539936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rByJaDdWPPvgL2ZbEOzSOLZrgUzfw/Iq4DVG8OnWpBI=;
        b=tPMl4XbdfndfaclJyMO4KpILvFAqXziL7R0t929jnidHFzvWv63/0434C0WFAMbEJk
         8Wag+KiRxYS2nVurdZAoZBkw0NIli+YmVCkPw+KD2eDIAGi3rWACyh89lsRjVyw680qU
         URDGWrSwfCBbVxAoh5yBkGd73ep+U5IWxf2+P65ZDZfAf7ofowvM+SSSzJomEaCNO4gs
         oqhngfjxooXIL1e+hvPJHZMjNpWJVQJJ7UxA9EGuZbrg1o9DbdyI7HqdolW8QQNARr/S
         928Sx90TbGwB7e4GVcYCqkSDEmngqSAlaSUimkI7c+68PSPteOHDahin8rrBMEY/GkiA
         eenA==
X-Forwarded-Encrypted: i=1; AL+hErF7nsz60+mCLVij25yAYtkCvoaEqJ9ZjkQ5GdECHD9PjpSNn5pZ9eFvFpGAAOVnpUh+oZvjy4VNBPBi3DU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIeALUv6oBJRFJo6n04qR2TQDlfbOBLEGvYligKjFJfrrbJmk6
	9B0nueyvpsAo5xJ8R8iJd/MG0KCWxQb0X1txXXdyqbl5reckf9Bnb/Gv
X-Gm-Gg: AZFdTZdfRiqlNFqojW8p0rLAXPnqDLBhxdd716h0DIvJhRgR4jnbmEOXfIUSR3bgAHX
	K5dtCD8WgXJZDShQ+upSijVLkrYPoRGnVL52NJUIounkOAljF3AwyPbdngq555gP1U4Ns3JMmIU
	SD8ioZwTmKDQHmGerJfwCRE1L4ZxiQf5vga5bk4RasbTzrcs2TAzimbKjzpMl6Q9HlDf2Wfsc73
	LsSkZtJ8BYPJunhKvI3GhI6Tlk8O70nwln00S5YuNHzwTykJZIFOAugC90PbVMhA16SYHQfMiLO
	rp8oRkrzfzElIt8JjAm0xElM/WaIb3OLnMPziH2bhmJdM2gSqaeusTiTE/ehHniWwf8B4mCUFp2
	WIruDf+ff/ipWtZL8Irx0lvVeRY8e6Vy3V3x48rNdNZSrYf5JF2ryzm6zk8Vp0ORAg+tj4wd4fF
	izEtlnpdaSsUbjLe25WvT7M/B7tKWWyY/ekZ+7u87j/RvJCABTPAyN4mD3/0k8bBIKPkRSs+eCY
	FVWlZNaYH4lyHfx01r53hCVJAVfnwwzR4XXAV7N54QfM/HHkf+1LWnCmwPJIXYvnRONKHsWg0+k
	1igxSGslPhH6K+6ZyTsmu0xmUVo3pS50k4Gf2uRjhIIrIiEquyzUD8i26ILxaOGEaVbFrU7axiE
	k
X-Received: by 2002:a17:90b:540d:b0:3b9:8904:e355 with SMTP id 98e67ed59e1d1-3bbbb422ad6mr1355235a91.26.1797935135545;
        Tue, 22 Dec 2026 02:25:35 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:35 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 15/15] pseries/papr_scm: Annotate locks for Clang context analysis
Date: Tue, 22 Dec 2026 15:54:02 +0530
Message-Id: <4314cd0e7f93df7dbe9a7a43e734d18ce3da9280.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

This adds Clang context analysis annotations for the locks used in
the papr_scm driver i.e.:

- health_mutex: This protects the cached health bitmap of a nvdimm, the
  time it was fetched and the inject mask which is applied to it.

- papr_ndr_lock: This protects the list of nvdimm regions which the
  MCE handler walks.

Two places access the health data without health_mutex. Mark both
with context_unsafe():

- health_bitmap_inject_show() reads the inject mask with READ_ONCE().
  The mask is always written with WRITE_ONCE().

- papr_scm_nvdimm_init() queries the health before the nvdimm is
  created, so nothing else can reach the nvdimm yet.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr_scm.c | 28 +++++++++++++++--------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr_scm.c b/arch/powerpc/platforms/pseries/papr_scm.c
index b9efdb667740..607b0d154cc8 100644
--- a/arch/powerpc/platforms/pseries/papr_scm.c
+++ b/arch/powerpc/platforms/pseries/papr_scm.c
@@ -49,6 +49,10 @@ struct papr_scm_perf_stats {
 	struct papr_scm_perf_stat scm_statistic[];
 } __packed;

+/* Protects papr_nd_regions, the list of regions which the MCE handler walks */
+static DEFINE_MUTEX(papr_ndr_lock);
+static LIST_HEAD_GUARDED(papr_nd_regions, papr_ndr_lock);
+
 /* private struct associated with each region */
 struct papr_scm_priv {
 	struct platform_device *pdev;
@@ -68,16 +72,16 @@ struct papr_scm_priv {
 	struct resource res;
 	struct nd_region *region;
 	struct nd_interleave_set nd_set;
-	struct list_head region_list;
+	struct list_head region_list __guarded_by(&papr_ndr_lock);

 	/* Protect dimm health data from concurrent read/writes */
 	struct mutex health_mutex;

 	/* Last time the health information of the dimm was updated */
-	unsigned long lasthealth_jiffies;
+	unsigned long lasthealth_jiffies __guarded_by(&health_mutex);

 	/* Health information for the dimm */
-	u64 health_bitmap;
+	u64 health_bitmap __guarded_by(&health_mutex);

 	/* Holds the last known dirty shutdown counter value */
 	u64 dirty_shutdown_counter;
@@ -86,7 +90,7 @@ struct papr_scm_priv {
 	size_t stat_buffer_len;

 	/* The bits which needs to be overridden */
-	u64 health_bitmap_inject_mask;
+	u64 health_bitmap_inject_mask __guarded_by(&health_mutex);
 };

 static int papr_scm_pmem_flush(struct nd_region *nd_region,
@@ -121,9 +125,6 @@ static int papr_scm_pmem_flush(struct nd_region *nd_region,
 	return rc;
 }

-static LIST_HEAD(papr_nd_regions);
-static DEFINE_MUTEX(papr_ndr_lock);
-
 static int drc_pmem_bind(struct papr_scm_priv *p)
 {
 	unsigned long ret[PLPAR_HCALL_BUFSIZE];
@@ -497,6 +498,7 @@ static void papr_scm_pmu_register(struct papr_scm_priv *p) { }
  * health information.
  */
 static int __drc_pmem_query_health(struct papr_scm_priv *p)
+	__must_hold(&p->health_mutex)
 {
 	unsigned long ret[PLPAR_HCALL_BUFSIZE];
 	u64 bitmap = 0;
@@ -1074,8 +1076,9 @@ static ssize_t health_bitmap_inject_show(struct device *dev,
 	struct nvdimm *dimm = to_nvdimm(dev);
 	struct papr_scm_priv *p = nvdimm_provider_data(dimm);

+	/* Context-safety: lockless, the mask is written with WRITE_ONCE() */
 	return sysfs_emit(buf, "%#llx\n",
-			  READ_ONCE(p->health_bitmap_inject_mask));
+			  context_unsafe(READ_ONCE(p->health_bitmap_inject_mask)));
 }

 static DEVICE_ATTR_ADMIN_RO(health_bitmap_inject);
@@ -1214,6 +1217,7 @@ static int papr_scm_nvdimm_init(struct papr_scm_priv *p)
 	struct nd_region_desc ndr_desc;
 	unsigned long dimm_flags;
 	int target_nid, online_nid;
+	u64 health;

 	p->bus_desc.ndctl = papr_scm_ndctl;
 	p->bus_desc.module = THIS_MODULE;
@@ -1240,9 +1244,13 @@ static int papr_scm_nvdimm_init(struct papr_scm_priv *p)
 	 * Check if the nvdimm is unarmed. No locking needed as we are still
 	 * initializing. Ignore error encountered if any.
 	 */
-	__drc_pmem_query_health(p);
+	/* Context-safety: the nvdimm is not visible to anyone else yet */
+	context_unsafe(
+		__drc_pmem_query_health(p);
+		health = p->health_bitmap;
+	);

-	if (p->health_bitmap & PAPR_PMEM_UNARMED_MASK)
+	if (health & PAPR_PMEM_UNARMED_MASK)
 		set_bit(NDD_UNARMED, &dimm_flags);

 	p->nvdimm = nvdimm_create(p->bus, p, papr_nd_attr_groups,
--
2.39.5

