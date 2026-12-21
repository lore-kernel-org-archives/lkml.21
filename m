Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853259;
	b=PtwmfYm+gPChnbZHCmwqEpoVHzj0WzqNzxzOOuVjR/qKqnBBvWr0X8AL5Z/RCxf07a6f
	 Nqd8cE0YjVh+sgj7CMUVa0Sm48mmMXPv2Tn/0OoGuLQSgjA9Cg56GEoZtQgdo3/oOtTZZ
	 xMssXRPmAE2rXSW0b7CJpJalgbo+5eA/kmTqajGEFcaclMzs7dum/qTxYd2obJuRZxfln
	 esBoREotymeMxyhZZitlKTO3/7hAGUjI8TnOPb+CHlkvuX30UcdC+onVqLvWXUgvUhYCS
	 dvtAyBE48IlQTF1LDqeozXXGtpKwwXCrXQJGJgmOs62Yp0vYH4YOpr5BjgjgeEQjRbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LixDejokRrOvI1FE7NdVYK+eoaoCBjKZuSzF17cBGSM=;
	b=yCGbnqj/WcxaNf2aeklV55y9lMUPB5RDUIxRSC/6jlHKVhjG0GvbXHzMXvHkdW9QwP4Y
	 RqZZCL2w02/81Hy21eVBUDccLgK07ieB2yFHBgwhWWbHb8i9uhKj0geiduBouEcQlrXMX
	 gcXNXdtxQM7IN+q/QYb/kCqtGm1saP4zodCaWq0SdMrWjAU8Hng5pOWbHN2Fo/mcQiREG
	 VGSyDjTFT8/J12lRgJidrZDYf15DyZaX9TeuLM5df0TWc4oOJnxToqldz4uEUoQvzXxKy
	 up/o64xiIzM+FSNorwu2X5u3JFnj+jMSO+lG6G/V1RLka8oM41RgSFyQgmE5TTxpvzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNzWx5Ag;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5CF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNzWx5Ag
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681f48a0295so646286d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853258; x=1798458058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LixDejokRrOvI1FE7NdVYK+eoaoCBjKZuSzF17cBGSM=;
        b=aNzWx5AgLapsZikzWV9d8pwvd7AkTaRrphq9e/Hd1FM9iOt+bUJ6QC2tCQ3w7onKZ4
         zuRr7+TNh1B/T7lCHzNeuALn7AweW9f/xKci1hCmHSU+PkvphfepBTgT14guYPvgrbxs
         HecPbOf9+aCTC7ZYXZ1yINcvs7Z7V0qH/AroUEUmWM51+lQSIf1mZeFZVNFwcTwMkcB1
         RhUennE1eelWg1s1GKlht9msHhXqfMxRL2QM05/zA2wmXnUCN32iDF+TfifYs7TQdNlI
         WRuNTdaSF9KTEbIJmumaOgzXkt1SvAz6RNA3Xx6cDSKk3mQG3DfCunVTnYr2Pzbfb/Fp
         UOMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853258; x=1798458058;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LixDejokRrOvI1FE7NdVYK+eoaoCBjKZuSzF17cBGSM=;
        b=04o0SN8+zqPxewDIYMHiOHeHbhYKqWPx/mfe3PBCEd46LNlBPil8Zjqor4Q2uATHpG
         VADyAwFZCRS6lg9OwXuUkvFRmIAVVjiYyWaUi9f6zkQZAM+Gj0ae9S6sWs0OgZoFYKcw
         2l43qbyHh3jiMTIswl9E8oAZRTOYZSygykkLEYmiAUR6/wA0eeIH7t6W3fPnrT/mwSs8
         84FWOJ/0rdeVf0Db1zR2o1uTRwvNx48hJwfYOy5Kqtq5UTV6zNV8pbkmlVd82/HYTsfI
         LkJigV+zS/esPBOWHN/X9T4xiVd4sbAI2JzcCAAEomjXceXjLgoiZ4dw8ebmTIAp/2XO
         sFdQ==
X-Forwarded-Encrypted: i=1; AL+hErHCuzr28+8nGz38XXz5Fi1QYv5agn/V+9alvhr0gXybw1zvQOCy+wxKxWMRBO+aKffBI4sh3cslzSvXjdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc73O9d2CR2RLus6umzpmowj/I6PocpwyIHzHU261RWDXRqSnZ
	Vre0Z/qcknwekG9BxqThNv1JD6pzDAfL7XHkvXzVEIUq3l+2CaE6jXrQ
X-Gm-Gg: AZFdTZfgqaljnhvyMZ7d95331YlHHYyNvSNHiglZlOpMpLA3ttOgql4TrYlzxy0l6Zn
	hM9EjG9pU8AkZIAqjUQvOp1suT8+/aysebvEhjGlzg8dczzpL3k1iKebPPn7oKUuAYwFQEk79sY
	qJXjeW13eQ6/LqIPRU9wQxzslxCpOFtRrMtiSVQtMLsdjYv3WBtMdinbVv+BGJAVD9eXE5e8pe8
	Tp0e2veD4Zsivp32M9yyI/w8fLGmQxZKp6QIrZv5n9iKQewYOdJxf70R8GY41tGGyY0olHle89r
	0XpEAaNAcn99VKzD8hTBFzRO6bZEgGb4xm6mgeD6s20dmrI2JopUVNM/CAHgiE9Fr6OmPBWxvR4
	znbQfrxOOKk0M4967M2qv46cLAZTBQT05Fr0WIcCZxEmAdsd3SwjcXJqUBECFgZRqOUZnMrjJPO
	k7gbU3jTOtVokPENXOnejhJmT4sC1WGCCqT183jpSu3rqsujQRMJvKLl/WtpfLQNfeET7wrENq4
	Ji1aTl14gs6w1O2Ggf5eSR9dSDcKIbH5LwlXL2NnbVSVepLVIpHoTGdi32nBN7mkBWfaaKVQktq
	LAsgElvQALSabx6TtDuhnBOrYiT8K+lRpQONat2IeaZRpPPOdo+pI8w0uMSZNubP8ze1Y49ZBv0
	g5+ixUb6HFbJqPKh6alBP+ncm3RNsMEWVSREnETEnJFSN37eQ2A==
X-Received: by 2002:a05:690e:4388:b0:680:afe4:80b8 with SMTP id 956f58d0204a3-681d9eada05mr987095d50.30.1797853258211;
        Mon, 21 Dec 2026 03:40:58 -0800 (PST)
Received: from mm-saas.. (h37.29.184.173.dynamic.ip.windstream.net. [173.184.29.37])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bd9b0sm2639111d50.9.2026.12.21.03.40.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:40:56 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
	Michal Wajdeczko <michal.wajdeczko@intel.com>,
	Guangshuo Li <lgs201920130244@gmail.com>
Subject: [PATCH v2] drm/xe/pf: Reject zero-size migration packets on restore
Date: Mon, 21 Dec 2026 11:40:55 +0000
Message-ID: <20261221114055.1285852-1-jameswidner2@gmail.com>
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

pkt_init() returns success for a migration data packet of size 0
without allocating anything, which only the trailer packet needs. A
VRAM packet of size 0 written to the restore stream is therefore
complete after its 24-byte header with data->bo NULL, and
xe_sriov_pf_migration_restore_produce() queues it for the restore
worker. A VRAM header with an unsupported version is queued the same
way with a non-zero size, because xe_sriov_packet_write_single() does
not check the header error.

In the worker, pf_restore_vf_vram_mig_data() passes the NULL data->bo
to __pf_save_restore_vram() if the offset and size lie inside the VF's
VRAM, and drm_exec_lock_obj() then calls drm_gem_object_get() on a
NULL object in the PF control worker. A VF without VRAM is not
affected. The header comes from the holder of the VF's resume file in
xe-vfio-pci, normally the VMM, or from root through the PF's debugfs
file migration_data.

The same missing backing affects the other payload-bearing packet
types: a zero-size descriptor skips the DEVID/REVID checks, and a
zero-size GuC packet reaches drm_suballoc_insert() and its
WARN_ON_ONCE(!size). An unsupported-version descriptor with a
non-zero, 4-byte-aligned size reaches xe_guc_klv_count() with a NULL
data->vaddr and dereferences it.

Reject a zero size for every packet type except the trailer in
pkt_init(), so all payload-bearing types must have backing storage.
Then refuse a non-trailer packet with no size or no data->vaddr in
xe_sriov_pf_migration_restore_produce(), before it is queued; this
also catches the unsupported-version headers that
xe_sriov_packet_write_single() still queues after the failed header
initialization. The write then fails with -EINVAL and the packet is
freed on the existing error path. Testing data->vaddr instead of the
VRAM-specific data->bo keeps the union member private to
xe_sriov_packet.c.

The KUnit case checks xe_sriov_packet_init_from_hdr() and the produce
function for zero-size and unsupported-version headers of every
payload type, and that a zero-size trailer still initializes. Under
UML on this base the suite passed with this patch, and a W=1 build of
the touched objects was clean. Not run on Xe SR-IOV hardware, and the
restore worker never ran.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Reported-by: Sashiko AI review <sashiko@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261221030758.2621914-1-jameswidner2@gmail.com?part=1
Fixes: 49cf1b9b609f ("drm/xe/pf: Handle VRAM migration data as part of PF control")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: James Widner <jameswidner2@gmail.com>

---
Changes in v2:
- Reject a zero size for every packet type except the trailer in
  pkt_init(), not just VRAM in the restore router, so empty packets of
  any payload type are refused where their backing is allocated.
- Check !data->hdr.size || !data->vaddr for every non-trailer packet in
  xe_sriov_pf_migration_restore_produce(), which catches unsupported-
  version headers queued without backing for all types and stops
  reading the VRAM-only data->bo union member directly.
- Extend the KUnit case to all payload types, covering both the
  zero-size and unsupported-version cases.
- Use KUNIT_ASSERT_EQ for the negative producer checks, so a regression
  stops the test instead of continuing with a packet the producer may
  have freed.
---
Guangshuo Li's unmerged "drm/xe/pf: clear pending packet on header init
failure" (https://lore.kernel.org/all/20260708071502.722393-1-lgs201920130244@gmail.com/)
makes xe_sriov_packet_write_single() stop after a failed header
initialization and clear the pending packet; this patch does not
replace it.

Among the stable branches this applies only to 7.3.y: 6.19.y to 7.2.y
do not have the KUnit file it extends.

The test code and the logs are available on request.

Base: drm-xe-next 8ec0a4d415ef. The touched files are unchanged in
drm-xe-next 7a89d49b66e1, drm-xe-fixes d0147a1e569a and mainline
015013480955 (checked 2026-12-19).

 .../gpu/drm/xe/tests/xe_sriov_packet_kunit.c  | 41 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_packet.c          |  2 +-
 drivers/gpu/drm/xe/xe_sriov_pf_migration.c    |  4 ++
 3 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c b/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
index c2720b461..c518c8fb6 100644
--- a/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
@@ -75,8 +75,49 @@ static void test_descriptor_init(struct kunit *test)
 	}
 }
 
+static void test_restore_payload(struct kunit *test)
+{
+	static const enum xe_sriov_packet_type types[] = {
+		XE_SRIOV_PACKET_TYPE_DESCRIPTOR,
+		XE_SRIOV_PACKET_TYPE_GGTT,
+		XE_SRIOV_PACKET_TYPE_MMIO,
+		XE_SRIOV_PACKET_TYPE_GUC,
+		XE_SRIOV_PACKET_TYPE_VRAM,
+	};
+	struct xe_device *xe = test->priv;
+	struct xe_sriov_packet *data;
+	unsigned int i;
+
+	data = xe_sriov_packet_alloc(xe);
+	KUNIT_ASSERT_NOT_NULL(test, data);
+	data->hdr_remaining = 0;
+
+	for (i = 0; i < ARRAY_SIZE(types); i++) {
+		data->hdr.type = types[i];
+		data->hdr.version = XE_SRIOV_PACKET_SUPPORTED_VERSION;
+		data->hdr.size = 0;
+		KUNIT_ASSERT_EQ(test, -EINVAL, xe_sriov_packet_init_from_hdr(data));
+		KUNIT_ASSERT_EQ(test, -EINVAL,
+				xe_sriov_pf_migration_restore_produce(xe, TEST_VF, data));
+
+		/* A failed version check leaves a non-zero size without backing. */
+		data->hdr.version++;
+		data->hdr.size = sizeof(u32);
+		KUNIT_ASSERT_EQ(test, -EINVAL, xe_sriov_packet_init_from_hdr(data));
+		KUNIT_ASSERT_EQ(test, -EINVAL,
+				xe_sriov_pf_migration_restore_produce(xe, TEST_VF, data));
+	}
+
+	data->hdr.type = XE_SRIOV_PACKET_TYPE_TRAILER;
+	data->hdr.version = XE_SRIOV_PACKET_SUPPORTED_VERSION;
+	data->hdr.size = 0;
+	KUNIT_EXPECT_EQ(test, 0, xe_sriov_packet_init_from_hdr(data));
+	xe_sriov_packet_free(data);
+}
+
 static struct kunit_case sriov_packet_test_cases[] = {
 	KUNIT_CASE(test_descriptor_init),
+	KUNIT_CASE(test_restore_payload),
 	{}
 };
 
diff --git a/drivers/gpu/drm/xe/xe_sriov_packet.c b/drivers/gpu/drm/xe/xe_sriov_packet.c
index f50dc4e3a..b0cf258dc 100644
--- a/drivers/gpu/drm/xe/xe_sriov_packet.c
+++ b/drivers/gpu/drm/xe/xe_sriov_packet.c
@@ -126,7 +126,7 @@ static int pkt_init(struct xe_sriov_packet *data)
 		return -EINVAL;
 
 	if (data->hdr.size == 0)
-		return 0;
+		return data->hdr.type == XE_SRIOV_PACKET_TYPE_TRAILER ? 0 : -EINVAL;
 
 	if (pkt_needs_bo(data)) {
 		struct xe_bo *bo;
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_migration.c b/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
index 150a24111..91656d2db 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
@@ -253,6 +253,10 @@ int xe_sriov_pf_migration_restore_produce(struct xe_device *xe, unsigned int vfi
 
 	xe_assert(xe, IS_SRIOV_PF(xe));
 
+	if (data->hdr.type != XE_SRIOV_PACKET_TYPE_TRAILER &&
+	    (!data->hdr.size || !data->vaddr))
+		return -EINVAL;
+
 	if (data->hdr.type == XE_SRIOV_PACKET_TYPE_DESCRIPTOR)
 		return pf_handle_descriptor(xe, vfid, data);
 	if (data->hdr.type == XE_SRIOV_PACKET_TYPE_TRAILER)

base-commit: 8ec0a4d415ef6e1ec44edd2e3386f028e8182f7e
-- 
2.43.0

