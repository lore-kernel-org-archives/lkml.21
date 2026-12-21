Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859339;
	b=LgK63oT3Q91VtN6Ga+0w+IQhycnjzabGmA1cVYLZAG+dDjDTIfCAMtu4yabCN3s64buP
	 SUvSoSjC5EmLEqvBOJRi1lSkpHGx/s7PNjpJFUwhu7HNOpBL37Prp371crRGwT4HU4bfa
	 AzAqU5vqeTsQyPxXfVzXzDmmmb4cFTfxvE9rYORR+TIL1cBF+TLM2Sh38EwvvvppmQxfF
	 nirPvGiYNigcy+lBg1naMfGGARhAM/HoTQQYiZmTOHkPRSFL4he2xn5ZYUKnvPSK5aWX8
	 l6Vj3Qyaxeaggw969nwFna3hxxZah7tTMpWVE7CwpAhCGTMcDJCpoT9fYeMa5C6nhNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CgfD9xQ4dZW8Z9pqw6QdFl/EUW+22lbWFx5EnTfV6Fc=;
	b=ldK8mqDZ0qVb5HiwlqvG0z1lKcnKTWh1vUUz21V+ReYNySoWt8T3CzejoDZ1dP9nlYh/
	 mhB2xW7iDZopmTdgrHdXdUs9y9HPyfaeX3zyF8ZEKfyhhi0ptPc/gEIGWONZZR1Id5rS2
	 zeksi2c85fS2xLEJwadBdSlWq6sdkreOztYRL2CBh0jdHe347NEc0vJ7oQ1njKjb/2vhk
	 6QibSF70jlgBsx7uqTat0UhOs8EtDe378V00Tgu73S9rcV7KBrscW2Y2zHjCSB2SQGlht
	 ACFH5kGNJdIt+tBL3+zXBU9eZDB2M859lplyCczYkoneMObkFm8JhfHKBs59DIzwHtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=0jxVFnWb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDEA606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CDEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=0jxVFnWb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso14465875e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797859338; x=1798464138; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CgfD9xQ4dZW8Z9pqw6QdFl/EUW+22lbWFx5EnTfV6Fc=;
        b=0jxVFnWbL3FGvnroEYOJ97u/dpRp8KIUpKTTowHbUr49o+Og6WnoQhXLkw7N1whZtb
         i0srhLSotblLtMh1jkablx9MOKyzyS0qVaZhUi79LuHXSKjEOACWs1BSIO8hCbo5CLBc
         fDz0IJHGvYciPIK7IuVrOLFooCZoKG+E/8F5F1sZMnYYu6MdSL7U/mq/JbJFX4TO8ULE
         mB9KHbKAHd9t9QNUwpceSJJ/frBCQ1+7k4Vbb1jjRrYONoAquXvVqlDq/Dxt/uMzavNu
         ZcXhMTU++I0VUyLt+44QJ3Iltakb8OmdOPJ1hWhz40RsImW5W5eb1NGMpU0gjQSFh3zA
         9wrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859338; x=1798464138;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CgfD9xQ4dZW8Z9pqw6QdFl/EUW+22lbWFx5EnTfV6Fc=;
        b=rT+d0mUkEliFRjSMBwnP645krpzKwl8TMeKWsMkNWP0sxHSOBQq7TIRZat4QxZsdZ0
         h0asvOIR+AgJ/MWuBC/UmagB/S55m69iB6uA3cbwcyUsIe0BdQ0U3eiPt6wEYZnQs+cc
         sjQOo93LokMfrzKJpKc+SyxjU9R19vpQFFBs5fy/Vxg7kWgwza20jjjiiS0KXohp+B2M
         rIugtaC9AYqtSBaVfP6OzDDqobD+rR4I/FSH9OPK0QkLCP8Ku+zlS+YkBzDqb4uXYX1B
         r9yLbU+Aj4YlNCKdsyow/wWo5Huo9UaCgfeMdTBNZgCWtEOE5lzPKL1Wkcs8Wceg0Y1J
         E8Hw==
X-Forwarded-Encrypted: i=1; AL+hErFdfljdEPcPw43dWtgFZQDJtioVJ88TUDSP5hr8iQvjUnxGQZEswxI+LKRJ+tShUdTT52YS65FBIm1vePY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCjbqM0jiC8hM6MlJBt3SYVjmbM8KpD3/4xjO5Y42nNzf7cvQB
	CKosUV2SmjPAYqjhmbs4uSkooXwcfX8KyijTn6snz8k+qFmGIAuGUXfLJuU/5waCmYk=
X-Gm-Gg: AZFdTZdKUoKTfNH++O8h4ilp5MA5XHOwXYpkXREWu3U7RfrFcDScm+GYDzLGWlweUTd
	Z2RKYHdioLJiy9kD/OXPyd3jSPTyq7iTye3MVRnd2RlmpgTFmgXdpBu8O4wIkcfKCyK6UoZTw1U
	xegPNVQO057EWkie15plQnXVNlT/EVlmdctiLBH7oOsi1tI1EcDEBZ5v0Lz9+p1n9zJGfYalTE1
	QmAiK+yHgCFJNQjq/17drLspnYauu6C8YAUUn6INuktXTZKJnwp5safgMZsGN4hDuZAocuwmJgq
	nYwHv8EX6ucEXlnwwAf29yB+oSJzf0kcxEaupOy1aecU/OEYCdwrpoAm3AEy4hnjsceZZDRKKAK
	yZPf0O4asPbZVfPCNjb0tgDC9pWKdaQHOyrJxdzs3eQ/TN11M+zysfeDM2ZQFud4kvWQE7thyOz
	sWFco2+cl1wQ5nLVER0hU5Ww50wLwO0OimAkPpvMGhx2U2xDhM4oS5QijfXygv5obL/u6tkRRFb
	nOU20BahrL0JxFrplZGKz3EJPJnqwHqmyG93PklDuWayhp35vzPoosa4WvwRYJOigS1xyo6A9Ja
	0OmxZKqpMF3DUtY3xqEDtDC4T55ea5aqHXJ+Mlz0ma52tkmd/1XU4rD0m+zNiZ4SLPOt/wMviBd
	sv1GWojLp4ep59mSKyX5KvKhNmazwAV2cGVrpdg1ULesq5rQ9QJw=
X-Received: by 2002:a05:600c:8716:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bdb28d173fmr108041195e9.31.1797859337727;
        Mon, 21 Dec 2026 05:22:17 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm159086375e9.7.2026.12.21.05.22.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:22:17 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 17:22:06 +0400
Subject: [PATCH] drm/edid: Add a quirk for sinks with SCDC but no
 SCDC_Present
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
Message-Id: <20261221-edid-acer-v277u-scdc-v1-1-63b6c2a0ac48@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm1iG5DgVYyLodPRskAzFUJCu
 DuDLN/i/xVcs6nDvVoh62xun7GALhXIO4wvRYvFwFe+ETOhRosYRDPO3LYTukTBlJq6awIrUQ0
 l/WZNtvy3j+dpn/pB5Xe8YNt2/MzMPHgAAAA=
X-Change-ID: 20261221-edid-acer-v277u-scdc-ff5495a2e114
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Jani Nikula <jani.nikula@linux.intel.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2551; i=alchark@flipper.net;
 h=from:subject:message-id; bh=2K+CGCJlEbeAgcVy9AtkTzlPXiVaNYxc39beUj43idU=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrarC771MTYNF7xXe04Pbyewo7gxvVgnTNy5tWJ7qaM
 7DklMZ3TGRhEONisBRTZJn7bYntVCO+Wbs8PL7CzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 RjrGOkYMXJwCMNXXmRj+ad3ObAxoFnt5yNbnTRkDZ+vLMzNFM0tP5ewUPD6vldf6ACPDHrbvDGf
 CL2ZcaDjHbL3I0ZBtis+lNMvioC4HqZDg2y6MAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The Acer V277U claims a Max_TMDS_Character_Rate of 600MHz in its HDMI
Forum VSDB but leaves SCDC_Present clear, which bars the source from
scrambling and caps the link at 340MHz. Its preferred 2560x1440@75Hz
mode then fits only at 8 bpc.

The monitor does implement SCDC. With SCDC_Present set through an EDID
override, 2560x1440@75Hz came up at 10 bpc (371MHz), scrambled at a
1/40 clock ratio, with the sink reporting the scrambled stream detected,
all three channels locked, no character errors, and a stable picture.

Add a quirk that treats SCDC as present, and apply it to the V277U.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
This is a companion to the HDMI state helper fix that rejects rates above
340MHz on sinks without SCDC [1]. With that fix, the Acer V277U runs its
preferred 2560x1440@75Hz mode at 8 bpc. This quirk lets it run that mode at
10 bpc. The two patches are independent of each other.

Tested on a Rockchip RK3576 (dw-hdmi-qp) board.

[1] https://lore.kernel.org/all/20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net/
---
 drivers/gpu/drm/drm_edid.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index cb1e9e522d28..d06a7b01feda 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -97,6 +97,8 @@ enum drm_edid_internal_quirk {
 	EDID_QUIRK_NON_DESKTOP,
 	/* Cap the DSC target bitrate to 15bpp */
 	EDID_QUIRK_CAP_DSC_15BPP,
+	/* SCDC works, though the HDMI Forum VSDB leaves SCDC_Present clear */
+	EDID_QUIRK_FORCE_SCDC,
 };
 
 #define MICROSOFT_IEEE_OUI	0xca125c
@@ -184,6 +186,8 @@ static const struct edid_quirk {
 } edid_quirk_list[] = {
 	/* Acer AL1706 */
 	EDID_QUIRK('A', 'C', 'R', 44358, BIT(EDID_QUIRK_PREFER_LARGE_60)),
+	/* Acer V277U */
+	EDID_QUIRK('A', 'C', 'R', 0x0669, BIT(EDID_QUIRK_FORCE_SCDC)),
 	/* Acer F51 */
 	EDID_QUIRK('A', 'P', 'I', 0x7602, BIT(EDID_QUIRK_PREFER_LARGE_60)),
 
@@ -6334,7 +6338,8 @@ static void drm_parse_hdmi_forum_scds(struct drm_connector *connector,
 
 	info->has_hdmi_infoframe = true;
 
-	if (hf_scds[6] & 0x80) {
+	if ((hf_scds[6] & 0x80) ||
+	    drm_edid_has_internal_quirk(connector, EDID_QUIRK_FORCE_SCDC)) {
 		hdmi->scdc.supported = true;
 		if (hf_scds[6] & 0x40)
 			hdmi->scdc.read_request = true;

---
base-commit: 69c77d089100a3016a24a3c58e3ec6accc5f5ba1
change-id: 20261221-edid-acer-v277u-scdc-ff5495a2e114

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

