Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.221.237.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427768;
	b=EZ8XXlFyuvDcuNzN34qh5cRbA3elTMe4WZ/W+Cc5elOUry1rTclEDnr/ehWcThh4c5T1
	 GmczQBmo8KlFljW0U7pHiyZbmHdz5qGxkpCsa0OhuvRSa7uZihF9BSaA5I6E9iNYxm12b
	 X30FuWrFv8CX7GY/XFWBWfPU0WoPv1u2BIa1ds86NNl8b0DOGxfSNYdE0x0iK40awsaQS
	 xo3oyJkO83RdOssGZ3/FyxUgFDaWtbVH8SyjA/O73LMzLIoIz+edAVBHeJxH2k8yZHqEi
	 GMvrUJPde4aOPkrDbvQ3AQt2HegJwlhQsFxTE6Ok1vLYwl16RtobSWlIAxH+nL0RbZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427768;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=jPU9Cm7hsPPesMRtmOBTOxlVyD3SagaYYGGUwl8kelw=;
	b=WR3J/Gi3cktm7EYod0mJfymZrdtMwxeuqiccHJ4lD5OTO42LHCsJ5sloiTihsEqUa0X1
	 Oh8EdixdDgvENGIZ80FtiZNRYym096ZENeeqgqF/08vkpxIg2vNgbviBZCr1YExIBpJGs
	 44o6ADgxTP/rdxhujlTe/P3v8fTyADMfVUZrsLGq1nHCYzKbi6T95ARoV8t7H9oxyCo5Q
	 lfF9xefwCZmdPsuIUz/VnB//dBgGqXS1WYnFoNUCMPQctDGHKnn8kHRxdQUHjAk/cF5qp
	 EDI395Gd0r1L+2GCnrGrmqdKTt6DzCrM5Ug7UUGlSiJyXDXVPgbLinjH13xlRMX8I/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=0IK2Tima;
	arc=none smtp.remote-ip=89.221.237.246
Received: from send151.i.mail.ru (send151.i.mail.ru [89.221.237.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E14A606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E14A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=0IK2Tima
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=jPU9Cm7hsPPesMRtmOBTOxlVyD3SagaYYGGUwl8kelw=; t=1797427766; x=1797517766; 
	b=0IK2TimasrHelCeGAqi+yxMS8/dXGU+f8GkIP0PfnRY7wnqHjDvYoGEnyQj8Lb0rnN9GKt/PEl6
	4VETW+L44IIH3KkP4IXoO4tgiVzhMgHmvQ98vSwRR80onGJTLB7khJ7wtGeT5OFHcS5YMuX8XciyM
	PvQVBOshSEEsMMLc+MUN4TF/i7UR6zWEAacuoNLaWNsC6EsOp2Mccbm3O2ZnXuHB8g+vy/uf13/qr
	GJ2D1nwtmEycYL31HZGDP2qoGgRfOE7DrxcR4pOor1RCQFiwe79kNOkAptVZyye6+VAtsD3HP6Qo/
	/K1lZ4BoLTPZ7HYAbD2xnMQ7ZlEjfwffqz1w==;
Received: by exim-smtp-bb7b48ccf-bhj42 with esmtpa (envelope-from <s.mavlenkov@mail.ru>)
	id 1xdp4I-000000007ax-1d9J; Wed, 16 Dec 2026 16:29:18 +0300
From: bitey <s.mavlenkov@mail.ru>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Patrik Jakobsson <pjakobsson@suse.de>,
	bitey <s.mavlenkov@mail.ru>
Subject: [PATCH v7 1/2] drm/i915/display: Reset DPCD quirks on re-detection
Date: Wed, 16 Dec 2026 16:28:56 +0300
Message-ID: <20261216132857.10189-2-s.mavlenkov@mail.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216132857.10189-1-s.mavlenkov@mail.ru>
References: <20261215210122.12329-1-s.mavlenkov@mail.ru>
 <20261216132857.10189-1-s.mavlenkov@mail.ru>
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
Authentication-Results: exim-smtp-bb7b48ccf-bhj42; auth=pass smtp.auth=s.mavlenkov@mail.ru smtp.mailfrom=s.mavlenkov@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9235A4BBBA87F04091104E9A344CCC001565A56CCCD4EB8EA182A05F5380850401AB7C10ED9B10FA83DE06ABAFEAF67053CC38541AF304771053AF25F80988F92083B9DBA0D511FCC
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE74AE15F5B3BCE5735EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566E348064C9C6942FCFD1529AD362D230FEF57F7AAB7118D6379BF64546EE5CFF08EEF46B7454FC60B9742502CCDD46D0D6A1CB4668A9CA5FAF6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C0E95A866B274017E58941B15DA834481F9449624AB7ADAF372E808ACE2090B5E14AD6D5ED66289B5259CC434672EE63711DD303D21008E298D5E8D9A59859A8B6B372FE9A2E580EFC725E5C173C3A84C360781E301B93023135872C767BF85DA2F004C90652538430E4A6367B16DE6309
X-C1DE0DAB: 0D63561A33F958A58E8B5229B1497B575002B1117B3ED696A43537F1011105B372305013E4AE841EC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD7FF6DF7F8AE7C7A6B2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF50F6DFA67D8A39F2684EAF44D9B582CE87C8A4C02DF684249CC203C45FEA855C8F
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659C8749638E330EDF7C9077C951FBB96319D5088AF81F7627EE6371B890378F58A3F28DD072206DA2CB8341EE9D5BE9A0A0ACD845149161B205A008DE6DC61116F16E697A9506FA39F52EE4E5D9E54FDA4F44A2BDFCEC9DBD838705C4085B645248947CB5EE6AA4F0FCFECA0A3B40025F483DB18EBE73F7D69
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWIuxt1fBp6zPAP+qXqN/L60=
X-Mailru-Sender: 689FA8AB762F73937C9FA53A4753B3137959905D8C883854713FC042F0304CAF0415BC4EAB8FFE6EF3CDC8BC78C4DE7BDA68109F586B92E9CCFD498835386E8A2DDEA15287B001569AA14EBBF425EE34BC7555A253F5B2000D4ABDE8C577C2ED
X-Mras: Ok

intel_dp_get_dpcd() reads the sink identification and calls
intel_init_dpcd_quirks() on every probe of a non-eDP connector, but
intel_init_dpcd_quirks() only sets bits in intel_dp->quirks.mask and
never clears them. A quirk added for the previously connected sink
therefore remains in effect after a different sink has been plugged
into the same connector.

Collect the quirks of the detected sink in a local mask and publish it
with a single store, so that the quirks always correspond to the
currently connected sink. The mask is also read on the AUX transfer
path, which is not serialized against connector detection, so the store
and the load are paired with WRITE_ONCE()/READ_ONCE().

Fixes: b3b91369908a ("drm/i915/display: Add mechanism to use sink model when applying quirk")
Signed-off-by: bitey <s.mavlenkov@mail.ru>
---
 drivers/gpu/drm/i915/display/intel_quirks.c | 29 +++++++++++++--------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/drm/i915/display/intel_quirks.c
index ec3a79c..e619b4a 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -16,9 +16,9 @@ static void intel_set_quirk(struct intel_display *display, enum intel_quirk_id q
 	display->quirks.mask |= BIT(quirk);
 }
 
-static void intel_set_dpcd_quirk(struct intel_dp *intel_dp, enum intel_quirk_id quirk)
+static void intel_set_dpcd_quirk(unsigned long *mask, enum intel_quirk_id quirk)
 {
-	intel_dp->quirks.mask |= BIT(quirk);
+	*mask |= BIT(quirk);
 }
 
 /*
@@ -72,11 +72,11 @@ static void quirk_no_pps_backlight_power_hook(struct intel_display *display)
 	drm_info(display->drm, "Applying no pps backlight power quirk\n");
 }
 
-static void quirk_fw_sync_len(struct intel_dp *intel_dp)
+static void quirk_fw_sync_len(struct intel_dp *intel_dp, unsigned long *mask)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 
-	intel_set_dpcd_quirk(intel_dp, QUIRK_FW_SYNC_LEN);
+	intel_set_dpcd_quirk(mask, QUIRK_FW_SYNC_LEN);
 	drm_info(display->drm, "Applying Fast Wake sync pulse count quirk\n");
 }
 
@@ -86,11 +86,11 @@ static void quirk_edp_limit_rate_hbr2(struct intel_display *display)
 	drm_info(display->drm, "Applying eDP Limit rate to HBR2 quirk\n");
 }
 
-static void quirk_disable_edp_panel_replay(struct intel_dp *intel_dp)
+static void quirk_disable_edp_panel_replay(struct intel_dp *intel_dp, unsigned long *mask)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 
-	intel_set_dpcd_quirk(intel_dp, QUIRK_DISABLE_EDP_PANEL_REPLAY);
+	intel_set_dpcd_quirk(mask, QUIRK_DISABLE_EDP_PANEL_REPLAY);
 	drm_info(display->drm, "Applying disable Panel Replay quirk\n");
 }
 
@@ -100,11 +100,11 @@ static void quirk_disable_psr2(struct intel_display *display)
 	drm_info(display->drm, "PSR2 support not currently available for this setup, applying disable PSR2 quirk\n");
 }
 
-static void quirk_enable_dpcd_backlight(struct intel_dp *intel_dp)
+static void quirk_enable_dpcd_backlight(struct intel_dp *intel_dp, unsigned long *mask)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 
-	intel_set_dpcd_quirk(intel_dp, QUIRK_ENABLE_DPCD_BACKLIGHT);
+	intel_set_dpcd_quirk(mask, QUIRK_ENABLE_DPCD_BACKLIGHT);
 	drm_info(display->drm, "Applying Enable DPCD Backlight quirk\n");
 }
 
@@ -131,7 +131,7 @@ struct intel_dpcd_quirk {
 	int subsystem_device;
 	u8 sink_oui[3];
 	u8 sink_device_id[6];
-	void (*hook)(struct intel_dp *intel_dp);
+	void (*hook)(struct intel_dp *intel_dp, unsigned long *mask);
 };
 
 #define SINK_OUI(first, second, third) { (first), (second), (third) }
@@ -356,6 +356,7 @@ void intel_init_dpcd_quirks(struct intel_dp *intel_dp,
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 	struct pci_dev *d = to_pci_dev(display->drm->dev);
+	unsigned long mask = 0;
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(intel_dpcd_quirks); i++) {
@@ -371,8 +372,14 @@ void intel_init_dpcd_quirks(struct intel_dp *intel_dp,
 		    (!memcmp(q->sink_device_id, ident->device_id,
 			    sizeof(ident->device_id)) ||
 		     mem_is_zero(q->sink_device_id, sizeof(q->sink_device_id))))
-			q->hook(intel_dp);
+			q->hook(intel_dp, &mask);
 	}
+
+	/*
+	 * The mask is also read on the AUX transfer path, which is not
+	 * serialized against connector detection.
+	 */
+	WRITE_ONCE(intel_dp->quirks.mask, mask);
 }
 
 bool intel_has_quirk(struct intel_display *display, enum intel_quirk_id quirk)
@@ -382,5 +389,5 @@ bool intel_has_quirk(struct intel_display *display, enum intel_quirk_id quirk)
 
 bool intel_has_dpcd_quirk(struct intel_dp *intel_dp, enum intel_quirk_id quirk)
 {
-	return intel_dp->quirks.mask & BIT(quirk);
+	return READ_ONCE(intel_dp->quirks.mask) & BIT(quirk);
 }
-- 
2.56.1

