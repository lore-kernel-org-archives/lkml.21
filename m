Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419637;
	b=VEX0XgEfBHSLnjx/kU05m7DgXrILCw8ROnCCgXR4RAM4eA/5+ZSAhFKB7eEHU0paiRuD
	 nfng7RGwqBCeeRA0EBdOUU8RGm8zt7agl3e87BPS8hC3/92mDGhRFUIO+X2135Qpw+hue
	 crQvUOMhhTXqUg4KBLGZek6dozFWs/QGjZw/bBBCQaLrbod56jMxTjq9uVR5Db9ys0c4X
	 i9uZkAIOgBaBk9+q+zFpCcGADHCY6RX53y6I4saUiUAKx1Ltcbki2+s/xdHfYXLMJWYyP
	 e36aO1S8s2ATDZhg5Ug6QGSKegP46ac9XINgabnP+3X2bnoyRNpkjPMeguuOTg3lN4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aYOSRiX66k7rPay+QRWFwHEInfNFlvuSTqZgwwtM2FE=;
	b=SrBiOdmzYBRh3Ha6IgQw5fp5vzggW1j6CA2TGJZinymb5vGTVmdw9Ejx3m1t0g6zQKSv
	 VPlIFKYiI7GDi960GTdhSuwMIWKns6PhpNgMNVUARy8DQPnE9VEhHj3P85L36qkx+uCO+
	 AucuQLcPIy5+CY84Pv7k7TKJSCxWgfTcTJyyGtnSwF84hNPVMyMcf57KnpY/S0plWCxY7
	 MQjbYKsBlONU8AWKbfgGqKQbdyuoL+3g3nJ3wc6NKegjyfbIMm8metn/4p8dawK7tplP9
	 pz7x4RW7QKxuzFfBZpGfCUl9w5KNQcBqBMRnMQhGO0/UuyOmDes2mWQnshIU/MZlKQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nadox.se;
	spf=pass smtp.mailfrom=nadox.se;
	dkim=pass header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=mgMndq6F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88062606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88062606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nadox.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nadox.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=mgMndq6F
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so1939503a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:13:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797419636; cv=none;
        d=google.com; s=arc-20260327;
        b=bNWj+TS4JjySw/oWXqwk3Kj1n91evASQS9fj7IGRxOd6o4R8FvdimFIc2sc/RkRUv6
         xtE8R6S7pUXNm0pwUufRE/EmdwZ+/hL7l8vdSFBbUTdXEWBm0W+rWizwHEemTFtIQVHY
         mwOXf3/yc6rOndumbxT5p8GRlogqB2gALQBdX1CBSZmb2ydXPfiNCRW9xEBdBLQfrYPc
         k/kmZFe6f6m4AOgC04f45bb4a1urCU3QzW398DQ0RHLP30SgEgAGlbKN17nyJfSNYD1z
         Xkn9yCtxQCbdCTrQsJAKBocHlQZ/g4dcMuR3aVm8qG6rriR/v7vkJ8f4ieA6SoDa23b6
         x7FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aYOSRiX66k7rPay+QRWFwHEInfNFlvuSTqZgwwtM2FE=;
        fh=V9AeBafJgTW96HdC48wsxGAfd7Fe9P2uAL8tLCjpUN4=;
        b=Zsw+5sUfSKg4y1TBEwLTYCON7v4Wz9zO/s4zghr++Mk4c8A7KSWiQdUBUBEOojouuq
         hsAywOoQLECyNLEJL1Iasy8PfdMUxATY2exHP1WhCaHzSTGfZuJZJJOmBuZwSWdK532F
         gJX43Qya8bAESZEvHghXzUy+QIP//zVE99X6YRfA2lkz+eWy0Sjzrp3+iZs9+HImNJf9
         NcQSGzqM8fKdJDrRBx55uvL9jeD4Dpl/2ldWk4Qd87UMtgQ0XZV0UlxH04NeHgq8+qD8
         TedDjBaGOe8UxC+JBdC+bwaRDVgcsD7aVHcMcnAZ3JsaQ9Mt7UNIOilAWV8pUVpJ8sQs
         EmKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nadox.se; s=google; t=1797419636; x=1798024436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYOSRiX66k7rPay+QRWFwHEInfNFlvuSTqZgwwtM2FE=;
        b=mgMndq6FMrbbOqN11rBvt5HBqXnj4N1Sb8wCu9i5xsGTImQhP8BBZQjCIXRjHEl7kx
         muWl5/lvboACnOK5ln8xCdaqX2abhihzOecdXxy9zgNa4I0ebTdzNzf/Udbw/byBwG+i
         /HiuCJttLX2EmbLm9mIUH7Ozjh5YQNphCfrQBRYrI0O28LjPT3bEdJD5+zTzqo7DPG7W
         dheQskmJaqMJkx25YtJSiz0P677rSOuczClKbyCNOJmTefHNHt4iKqrIL72NrmCWwweJ
         bTow74HPhiLHZGDIcSHr/bdpcJSy9IjUpQszveAF+BZWvAnIFwTCccMFDYMX0jtnb8B9
         msyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419636; x=1798024436;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aYOSRiX66k7rPay+QRWFwHEInfNFlvuSTqZgwwtM2FE=;
        b=YmyMmvDoVa7kWuvempIIXsZSLYjI8oa4AiXn3g5tShMNm0wXLM5M7BDctBzekLl9wJ
         AOqYPb1mYRCL9hRfrAlPpiLEKxIlk0Qbg+AeNCH1bCpGxZt14oDlpYupm73krPWOUIFi
         wk+VEFzzhNg0M56h26bXLT2BFx8HcdsXEoLBkbLlQYFQE5TnBUTnrXVHKF+9bPfXIU2G
         7zZKFgx7/XMxGBZiMdz6tTfhqkzdahdUP4c/jyVR+eDrzE4zomS6soFWKGyNDSbEjLGo
         1mG/SvpsfgSsKHQ7ul8AjfVgolB4rR8uHyVhgF5Ic7zTKIcKJcw7XIPsOsyVnEcSg2NI
         J5pQ==
X-Gm-Message-State: AB4q+uEqeBn77EubFcDntKJAIRBUVg0KoNBp2OoqrgUctCQ/Or6+ByR/
	L4pifoHEfhB353Nbyo3UmpQizbeyQPNRgNR1jPNRqRum58Zg1EDGDvQ4TzwFXDWXuJawT9ff9XN
	FS6C6R25cRi5Zy0ZwjUHeFUPLpC0h8iApx4QZM1y8e4BjL230EPe+wQ==
X-Gm-Gg: AZFdTZfduVEaxrehsT2bCK8ESff2NmoyUNyihfae3f3k5aXdwG7VQzEAt7IeVTRF6Uf
	YrE8pLGXckJF1kGdetYfGN1egmy04FfktCzPEZDpAWkY9+4yj8dLw/tphMFERe49G2x/L7PWtc4
	XS7mijkyNVtp8gGlqN0kfwPkWHz0eCLl2AJRnot4NFfp6j0rXZJ18LWHbpVRBQrXuVAV7STz8yT
	MKLJLLMGGMehymB7skpeeqHehbLHNvmyJtwlIS0u5BgPZ1+KOquwBavJhmYl0yqwm5uN0XW6wG9
	M1tx3+CbH2+EG4zSF7GjVYgA2h/3YJlUtpTOi3G0ME8gbZHCKzLsyK2u0D3XDamNwnvVt5jLF3S
	FeO4BKhbUoUGIaUiP/Xx1EcL1Hw0D/Iv1lwqnKA4VW1wuk4+ALBmfqvsicZjPHvC4tDdPHuGEAo
	iQHuF7F/8ZGfNFSrXWrJsahvAxS+uaDO9RAMM3uwG0+8NjIaMSBbKrrs+qz6mup7WJiNUy6fR61
	Cp1
X-Received: by 2002:a05:6402:23cf:b0:6c5:4786:5794 with SMTP id
 4fb4d7f45d1cf-6c932863297mr1375924a12.11.1797419635430; Wed, 16 Dec 2026
 03:13:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat> <a9f7a0ba-b1b4-450f-8001-205a3259751f@mailbox.org> <ayJXwuBhgGSQHWFi@houat>
In-Reply-To: <ayJXwuBhgGSQHWFi@houat>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Wed, 16 Dec 2026 12:13:35 +0100
X-Gm-Features: Aa3M54pB3c61Pu2TUfbkIY65LQ9LbKI1XR-8udFvkFONdRBd_KcL8Idr4EicNyQ
Message-ID: <CAMN5SjY6Rrvrc9QhmhUxpkh93ms9e7DdMhyZjzWTn+Z7XB0BUA@mail.gmail.com>
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc" changes
To: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:23:54AM +0100, Maxime Ripard wrote:
> Generally speaking, it would make sense to me, but the actual output_bpc
> being picked by a driver is not tracked anywhere generic so we can't
> check it at the framework level. We need to call into the drivers to
> tell.
Thanks all. Then I'll follow Ville's suggestion for v2: the helper
stops looking at max_requested_bpc, and each driver that exposes
"max bpc" checks it in its connector .atomic_check(). It has to be the
connector check, so that the encoder and bridge checks that run later
in drm_atomic_helper_check_modeset() still see the flag. The drivers
that attach the property:

- i915/xe: add it to intel_digital_connector_atomic_check(), next to
"Broadcast RGB" and the others. That covers DP, HDMI and DP MST.
pipe_bpp and the DSC config are in the fastset compare, so it only
does a modeset if the result really changes.

- amdgpu: set mode_changed in amdgpu_dm_connector_atomic_check() and
in dm_dp_mst_atomic_check() for the MST connectors. I was wrong
about amdgpu in v1 (Sashiko caught it): dm_update_crtc_state()
removes the stream in the disable pass, so mode_changed still
gives a full modeset there, as today.

- dw-hdmi: set mode_changed in dw_hdmi_connector_atomic_check(); it
reads max_requested_bpc when it picks the bus format.

- vc4 and drm_bridge_connector with an HDMI bridge: no change, they
call drm_atomic_helper_connector_hdmi_check(), which sets
mode_changed if the output bpc changes. sun4i and meson only allow
8, so the value can't change.

link_status stays in the helper, as Ville said. "color format" has the
same pattern, but I'd leave it out of this series.

One thing I'm not sure about. Sashiko pointed out that on i915 DP MST,
mst_connector_atomic_topology_check() pulls in the other streams'
CRTCs as soon as a modeset may be needed. If the fastset check then
clears mode_changed on all of them, a commit without
DRM_MODE_ATOMIC_ALLOW_MODESET hits the "adding CRTC not allowed
without modesets" WARN in drm_atomic_check_only(). As far as I can
tell, "Broadcast RGB" on an MST connector can already do that today,
so v2 would add "max bpc" to an existing case rather than create a new
one. Ville, is that acceptable, or should the MST code only pull in
the other streams when the link bandwidth really changes?

Nicolas, your "min bpc" series adds min_requested_bpc to the same
place in drm_atomic_helper_check_modeset(). If this goes in, "min bpc"
would be checked by the drivers too. Which series should go first?

Ville, do you want the connectors_changed -> routing_changed rename
as part of this, or as a separate series later? I'd rather keep this
one small.

Andr=C3=A9
