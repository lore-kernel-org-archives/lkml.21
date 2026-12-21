Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822481;
	b=ksOFnhUJt/ILNCztpP8jm54Wr1pCFm2DmHQgwe0ZIpv1gxcWDGEVihgpntp0YPbobRy7
	 vFQe52ZGvcrM4SjHP5PX3KuExs5QPvoT41gE1DHSWTFMsAYCnabl16qPybAmZtI2FR5lZ
	 K7R7fS5HcQq8NJCk0IRBbKzfBrXArNgrSRN8NGQz2DgFrB/s+lBEYy9KxoTmTuxlEswSz
	 UbOesHNevaR9FJ87eSvXDwf6Z+DFHOTyLxlavyDvgOlgMO/5SKamOMdabclRe5DHY+X+D
	 Owm/6PBVuIt6/ciebYneKKZLzVyj0y3eeDDKefIQN6sTEQCuz4ydyk6G7sQ5F9+7Pig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=msmKi7FvkI90pTd2z1+BkPv92HcXhf4BlDUfO5QKxw4=;
	b=C+5KUX14V38zNESg9gLtaNbpbv7B6DLDoATzDkNvZcZVVwfr3KwzBY35AsmzyXovhJbn
	 hpZf+5WQIOYPQostoi+nABX/IWrn4/FZJfK1k1J4rHXB/15d8/QSuKB+DauJ6y50+BN61
	 9SFuAgMzwfgsAtO2KZE2x3SlBmPkDe8+azLzZEA78oK92ctGmbevwjz97h8UZYwawJ2ty
	 qtMnh4JZC0yUCAYosueYMkg/uU6WJoD/UWrORTK+5tVkdVKZggkXJUGo4PJVzzmriVWTZ
	 yLTmOwHaDXRF7SLHxUpv+wEYN6r0pZ1WglCEalOQz3Vn/64A86tP1tgoC4ideo1go3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWErtbWp;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B929E606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B929E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWErtbWp
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681d486e02cso1346336d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822480; x=1798427280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=msmKi7FvkI90pTd2z1+BkPv92HcXhf4BlDUfO5QKxw4=;
        b=XWErtbWpIt7GSnTKTOfGZ4kkhz0WXRvrZMkuQPUqbpMtOAPKzxhDaED3O27r9tImF4
         H2Ug4Nw4xuxbRFTV6q0dt39+h5zz3rQij/m0DX45FdoL1Uhg73aTMWcYAwFZgXgvy0J+
         sARoO4rwbSDGMC70T/sa2K8Ec0/YBn+BDxW2y6JXKSY2MCjL8zTQhrMLbXsPb5SMnJqt
         mKZZaL+rWHGKvETF5Rp5h9+kfnTbL8lsqi7zgHw+ZE1lbi9VBH8DtzzXigbJ2VjFlz+X
         ppIKEfKehwj+lKB+sYZSQnPqucWocR6LI0QzNLMYONz90E1+3bw+5OjgkR95rT2HmSU7
         EPvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822480; x=1798427280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=msmKi7FvkI90pTd2z1+BkPv92HcXhf4BlDUfO5QKxw4=;
        b=uRdAlU/qcqswwdwXACet+PLbpp2Ht6jajMFl6oTUfWwDGijtcRc4ZmoZTnQNSB9qj/
         egROiPJEPIns6UV569qZlfE5dftlEaAGY9P+KkgcQgaxiyHMzp7O+BmYQ4VfdYNmCqbY
         Hul+bF/YgzsogS91yKGdYA9ML6MrjF2PrARHsy210jqVVKa4IguyiTJ9xeybG4p+z3wi
         USyYtap8OWqgq8LnRrvIhBCcq7iIH/1MgUIeUdczblmUDODOtoeOBqGw9miTTjsq0Uyu
         90LIfCRPUdbK4JgE8F9pJhZZ7gg/5NGHC1NYBWN6tK1NEObsHHbz8MdJS+pi4S40Y1Hx
         HabQ==
X-Forwarded-Encrypted: i=1; AL+hErH5VAc0CIc41XCro8IexlJD2Xkj/cctRGpYM3eY9sHPbxetBKn0lowFysls/8IzhRXdZ6I1FNtttZCtoTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+UzODQjTQxM13LYuVc3NrhETXniDx/rNZbqjGeji8lgAQQYVy
	PZaA1E3BegrhWXwraT/g35oeA/lzZ0pNspJ5Z1AJLV3n4cA01bIG9nXa
X-Gm-Gg: AZFdTZcSQIALAlAZoCAbTH0s0HXtdppyiDCNm//htkH1pujgB/oKybRNqEZwhRJvvqT
	kSJxK1I++WZFm29H2+dCZU+TDmgsi2T2yebmWrmiKix3PRNyx/Nyp5SD0oPGeS9h+Wkr9mb6t1+
	Rm4+ew/8XLCAxIIH6Ug+WI3x5/OhHqpBptG01IuQNOlCizH5ELiipEcw1XccqkGPOw8hT6tkUi/
	zuscDUeoxVHXzUb/EAywHVbhkz8FJp9QbuotwR53JGYqN9UZOa8qtc2KBEQaKz5q52DbkisBNGL
	AyUYN/RoxA5PZKv28z27d9q6+FziZ1zPg7qyMwa2SSOEful99jFusCt0663HbgUs08h2RydBx39
	xW1WvRpwNR4efB2tpqa+2dpJtJl56u3CCDej9GwiZ4ux799uTtUTJpkdwGLdfYOXu5nTL6T9lcN
	K2SFc9LG2zVuOexNJWBN6CbxtxOy0gdWhuMTG4HGNai2D82SWh+p2nWefNzGB5izyj9pVnNFJQ8
	+FZEmA3pHraLMTera/0AmXtJstiPhGk2OLOcbm6Gfxl4NTdV13iKZQALvIcP6ierCqqdt+Jn/AO
	jJWWfRKFc6df46muLpRVivpafJj1FHCUc/6l46yBFegCC1XxSILtS+i7CMlPrH0X4AwaCsgG7YV
	ccF8rwpk=
X-Received: by 2002:a05:690e:1347:b0:67d:c046:4f71 with SMTP id 956f58d0204a3-681d9dd9e73mr2190607d50.23.1797822479728;
        Sun, 20 Dec 2026 19:07:59 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d91aeaa6sm2307973d50.0.2026.12.20.19.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:07:59 -0800 (PST)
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
Subject: [PATCH] drm/xe/pf: Reject zero-size VRAM migration packets on restore
Date: Mon, 21 Dec 2026 03:07:58 +0000
Message-ID: <20261221030758.2621914-1-jameswidner2@gmail.com>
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

Refuse a VRAM packet that has no size or no buffer object in
xe_sriov_pf_migration_restore_produce(), before it is queued. The write
then fails with -EINVAL and the packet is freed on the existing error
path. Only VRAM is covered: GGTT, MMIO and GuC packets with an
unsupported version are still queued with a NULL data pointer, which
their restore functions then read through (by reading the code only).

The new KUnit case hands the produce function an empty VRAM packet.
Under UML on drm-xe-next 7a89d49b66e1 the suite passed with this patch.
Without the check the case crashed the test kernel: the packet went on
to the GT restore code, which read per-VF state the test device does
not set up. Test-only cases writing through
xe_sriov_pf_migration_write() with stub GT state saw both VRAM packets
queued without the check and refused with it. Not run on Xe SR-IOV
hardware, and the restore worker never ran.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 49cf1b9b609f ("drm/xe/pf: Handle VRAM migration data as part of PF control")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Guangshuo Li's unmerged "drm/xe/pf: clear pending packet on header init
failure" (https://lore.kernel.org/all/20260708071502.722393-1-lgs201920130244@gmail.com/)
makes xe_sriov_packet_write_single() stop after a failed header
initialization, which would also cover the other packet types; this
patch does not replace it.

Among the stable branches this applies only to 7.3.y: 6.19.y to 7.2.y
do not have the KUnit file it extends.

The test code and the logs are available on request.

Base: drm-xe-next 8ec0a4d415ef. The touched files are unchanged in
drm-xe-next 7a89d49b66e1, drm-xe-fixes d0147a1e569a and mainline
015013480955 (checked 2026-12-19).

 .../gpu/drm/xe/tests/xe_sriov_packet_kunit.c  | 20 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_migration.c    |  3 +++
 2 files changed, 23 insertions(+)

diff --git a/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c b/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
index c2720b461..bd8aefc81 100644
--- a/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
@@ -75,8 +75,28 @@ static void test_descriptor_init(struct kunit *test)
 	}
 }
 
+static void test_restore_rejects_empty_vram(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_sriov_packet *data;
+
+	data = xe_sriov_packet_alloc(xe);
+	KUNIT_ASSERT_NOT_NULL(test, data);
+
+	/* a complete VRAM header with no payload and no buffer object */
+	data->hdr.version = XE_SRIOV_PACKET_SUPPORTED_VERSION;
+	data->hdr.type = XE_SRIOV_PACKET_TYPE_VRAM;
+	data->hdr.size = 0;
+	data->hdr_remaining = 0;
+
+	KUNIT_EXPECT_EQ(test, -EINVAL,
+			xe_sriov_pf_migration_restore_produce(xe, TEST_VF, data));
+	xe_sriov_packet_free(data);
+}
+
 static struct kunit_case sriov_packet_test_cases[] = {
 	KUNIT_CASE(test_descriptor_init),
+	KUNIT_CASE(test_restore_rejects_empty_vram),
 	{}
 };
 
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_migration.c b/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
index 150a24111..76f62ef4d 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
@@ -252,6 +252,9 @@ int xe_sriov_pf_migration_restore_produce(struct xe_device *xe, unsigned int vfi
 	struct xe_gt *gt;
 
 	xe_assert(xe, IS_SRIOV_PF(xe));
+	if (data->hdr.type == XE_SRIOV_PACKET_TYPE_VRAM &&
+	    (!data->hdr.size || !data->bo))
+		return -EINVAL;
 
 	if (data->hdr.type == XE_SRIOV_PACKET_TYPE_DESCRIPTOR)
 		return pf_handle_descriptor(xe, vfid, data);

base-commit: 8ec0a4d415ef6e1ec44edd2e3386f028e8182f7e
-- 
2.43.0

