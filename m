Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137784;
	b=g+a2tnj/9YfLBKfmI2AbGzxTjWPLFzxArfvqphK4zL54ppU2V8yBrKpVZy/uoDokMEBL
	 fTNQESGYykwGylENeKbQnxtQSSlXkpnL9fJKAqYTIVZcc+5iw82iasg7lz2DtkGc07+Z1
	 HTMnnz3V/jBf06bAhVVfyw98lwMGy08N47xh2aNHFfePbyIuo+JRoBQGTKhdJ3LiBlyzp
	 Yk7A7w1oYQZwKARnlkHxky39xPvqhjDSPKWcjedPWfeCHiejrxGz4kFSRzF6hGisL5ugT
	 Cxhzln2Kyu0ZlwfVWyugl2yAypTqyvECM4Pilgxa/NpzgfsFPvK/g5ZvUxXsdhlD2rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137784;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=YR2OHX8rYiJE4Ig6Sxdt/3AYsKaqxnaSS/Qq+nZwOCY=;
	b=4vkLkYhNTGwJg7Ee6GeLIKj8srYcma3U3k+yZwUSXP8lrHN2aeS436qivc+PdO/qE5eg
	 nU3EzhdtRMgF6zCWmDGp9ksGmfdfOzVe1JItdluOwMR/tVxqfuF7MgcM4EgNLoW1SMfUA
	 zOb0gKvfnQKQDg9JPv3h5VSEfvQmOckKwb5cRMcLJ8G9x9gmcuD1sus9vx0VsF+zfvBs1
	 1foaq0U8JlSG385bL9dFhjxtdkYZyQKSkZbNdxvgAncsg3GGF0O/aYJ7ZBDeyHEljUd7y
	 SR71xkvFBbEbfZS4kHeeW4rOU3Io0Hh/ofg+smS+m4fNtUZ/NdxqQVAvUZBs5iydknw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=eqTEc1Ww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2849606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2849606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=eqTEc1Ww
ARC-Seal: i=1; a=rsa-sha256; t=1796137748; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Tun2eOVDZyWslaTFkmBoxNvJuZFkO5ZwfnIGCC0eN2Wl9I4OM1O1HV9s33VvLjDD6l6Ir3Kmy6mOUm+S5/lLhtYYPixcFY5sin2rfZrqtktpYdnnwHfxoRgApv6+ZY0Kml+vuriFzuVp49Ypn1PawfFdO/qn4rMT5H/PweeZJag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796137748; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=YR2OHX8rYiJE4Ig6Sxdt/3AYsKaqxnaSS/Qq+nZwOCY=; 
	b=HDMt5KL6YOG5TKSZs++DFrLGhdW7JG2/H6wGdw7YdcS6gLuqk+ipLBsrexrAZKjN/SaI4gQtkOLmaS/C0EgsDs6JJTIggfdihd0hx7q1shYRa4uHpCDaH5mz1n4nkzR8oBOHIdHoVsvAhb39U7RrvlClpyIVCAV67NdrQfaWjbc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=eqTEc1WwGemFXom9xWtc2lO8KxWfGQb4jhG9MxVTwPITkCJof2CS1sCd1Awi/6oFgWe/+B8riKhWZeBnmffVMpnA3KOu8lagiahbn2xlxgIZrlq4A6oWW6w7PP2dBtO9APElQSRMkCdpb+Y5ECor44wU2eZq3/zzx0QlZo2cfcw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=YR2OHX8rYiJE4Ig6Sxdt/3AYsKaqxnaSS/Qq+nZwOCY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179613774457429.073271723665243;
	Tue, 1 Dec 2026 07:09:04 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Daniel Stone <daniels@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 John Harrison <John.Harrison@igalia.com>,
 Jan =?UTF-8?B?Q2xhdcOfZW4=?= <jan.claussen10@web.de>
Cc: Jan =?UTF-8?B?Q2xhdcOfZW4=?= <jan.claussen10@web.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v6 2/8] drm/display: hdmi-state-helper: Force modeset on
 colorspace change
Date: Tue, 01 Dec 2026 16:08:59 +0100
Message-ID: <8eSqdY4QQSOsnKpNfulqiA@collabora.com>
In-Reply-To: <20261121160725.6344-3-jan.claussen10@web.de>
References:
 <20261121160725.6344-1-jan.claussen10@web.de>
 <20261121160725.6344-3-jan.claussen10@web.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Saturday, 21 November 2026 17:06:54 Central European Standard Time Jan C=
lau=C3=9Fen wrote:
> The colorimetry signalled to the sink is part of the AVI infoframe,
> which is only updated on a modeset. A change of the colorspace
> property therefore never reaches the sink.
>=20
> Treat a colorspace change like a change of the Broadcast RGB, output
> bpc or output format, and force a modeset.
>=20
> Signed-off-by: Jan Clau=C3=9Fen <jan.claussen10@web.de>
> ---
>  drivers/gpu/drm/display/drm_hdmi_state_helper.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gp=
u/drm/display/drm_hdmi_state_helper.c
> index 7cdb7ca3dc12..9368e53c5945 100644
> --- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> +++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> @@ -925,7 +925,8 @@ int drm_atomic_helper_connector_hdmi_check(struct drm=
_connector *connector,
> =20
>  	if (old_conn_state->hdmi.broadcast_rgb !=3D new_conn_state->hdmi.broadc=
ast_rgb ||
>  	    old_conn_state->hdmi.output_bpc !=3D new_conn_state->hdmi.output_bp=
c ||
> -	    old_conn_state->hdmi.output_format !=3D new_conn_state->hdmi.output=
_format) {
> +	    old_conn_state->hdmi.output_format !=3D new_conn_state->hdmi.output=
_format ||
> +	    old_conn_state->colorspace !=3D new_conn_state->colorspace) {
>  		struct drm_crtc *crtc =3D new_conn_state->crtc;
>  		struct drm_crtc_state *crtc_state;
> =20
>=20

=46orcing a modeset is quite a big hammer. Are we sure that a change in AVI=
 infoframes
necessarily need a modeset? Can we update the AVI infoframes outside of con=
nector's
atomic_enable instead?



