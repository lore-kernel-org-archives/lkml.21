Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478177;
	b=2aE6vG2JVuC1bqIPFMcg0HRY0lrT5hg30IpWJRtvhlf59C0utuyJDC5HBFkjt5RXr9JZ
	 w1cnkPWoWVuSSpdq9Z7ONRGDA1z/Inm1g3AwiCNvGnpA5b7Whw4fkhcGbHDzYC/ne0LbA
	 0PW/Tf8Dwo36OC/AaFTnLkPDTPPgU6MqvJvGhkaST+yjpNBNgy8lKO+v6TF4YAW/ogFPG
	 aokq3+pdGiUOrhAiYtsnK71IDHQ6phUJ0eOHCLB8HwTjQnKDGOIlgnZq9sbbe5kmiHLNR
	 HIBm//AadSNI4yhLmquFXX9J1qHK6ZhvbRO2W6ctTl41RnPq1SlvnfA80xeogR2i3og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478177;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=0sdOH+ree5IgSPVQKTOIGghF0UA7yYGr+BoCWpeeYkw=;
	b=HS3uEoPhoj81LOsZmCWyDZLgIe9HxMQCykYqQFNXv+eaXLEPek2fppdPV6lez2UyxRk6
	 +So6APd7rv6+82+uSwjFldxO3/sLOlUbpQxxHUMNN+ioEmk9fOnIdIqEHoHYmjNTJlMwA
	 X1D1ldMkQA8v8DcjjPT3Y3hoXzu55+BddCDK6zRjt+Q7++EHNfn3HXWAtRNU6mAfyn2Sq
	 vuVWWeC3yTggQ+tfoWVnEEsEkBF0E0Ex2xM1YBBoj+FBQqWHF5mZg6xuruwmDEE2tjQzT
	 x7qC8cy+2RpRb/Mm2SWqfviyNIkr8zrxvh6YuF9pUYllKHCzBFiqGdqObAoV8lbKAuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpO4nr5N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6F6606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpO4nr5N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D80261F000DC;
	Mon, 28 Dec 2026 17:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478177;
	bh=0sdOH+ree5IgSPVQKTOIGghF0UA7yYGr+BoCWpeeYkw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UpO4nr5NtOKbQPujpkE5O/G6p/vwTF7WCiEWx/6lSLknB6QO2PynmX/8bNchjlx3+
	 q7PvG1MUQP9A+GRvGJgLacMco9ZMJN6e037Je9PiFbzHqPVMd3JviP/92aGWj8HqPg
	 bXGnbMBRCn0ksu3E+Yjvb4ziBmA4eh7FFO7+56SdBAXCRxpuyibkV+fjADIy7faGkX
	 7+4k9P7/5Cc/Riw1sUJDrYtcCKmMhWo+KbvUktiVdn+PIAnlHiGIXraQD3dF51Wc9I
	 ZZwNMsJwzYDxsk9PUNgYrYU/lwwgfwPHoEDP3FuzYBq2LkBthpbIEMFsAHK9g6HdOB
	 iOKfs4blSUiEA==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Mon, 28 Dec 2026 11:15:59 -0600
Subject: [PATCH v13 04/13] drm/amdgpu: Check bios_scratch_reg_offset in
 backlight level helper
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
Message-Id: <20261228-superm1-backlight-property-v13-4-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
In-Reply-To: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
To: Maxime Ripard <mripard@kernel.org>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Harry Wentland <harry.wentland@amd.com>, 
 Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>
Cc: Mario Limonciello <superm1@kernel.org>, 
 Xaver Hugl <xaver.hugl@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org
X-Mailer: b4 0.16.0

Ensure adev->bios_scratch_reg_offset is non-zero before accessing
scratch registers in amdgpu_atombios_scratch_regs_set_backlight_level(),
so they are not accessed when they were never set up, such as in KUnit
tests.

Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
---
v11:
 * Clarify the commit message
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c
index 27c0dc8f6137a..2d8c2ba04e670 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c
@@ -1622,7 +1622,12 @@ void amdgpu_atombios_scratch_regs_engine_hung(struct amdgpu_device *adev,
 void amdgpu_atombios_scratch_regs_set_backlight_level(struct amdgpu_device *adev,
 						      u32 backlight_level)
 {
-	u32 tmp = RREG32(adev->bios_scratch_reg_offset + 2);
+	u32 tmp;
+
+	if (!adev->bios_scratch_reg_offset)
+		return;
+
+	tmp = RREG32(adev->bios_scratch_reg_offset + 2);
 
 	tmp &= ~ATOM_S2_CURRENT_BL_LEVEL_MASK;
 	tmp |= (backlight_level << ATOM_S2_CURRENT_BL_LEVEL_SHIFT) &

-- 
2.53.0

