Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849246;
	b=mKwg142IHZ+iKk/jbTIOYW9e8hv8/2ArNF/7esUEvWA8+URhZg5/MReck1OUs2PDJbQC
	 opZnC9uXF6qew5rYlWzxDu3sx4jot6eqoCorDs+AtSv+7FHjsn4n8pMDI8tuYFhRUjbPO
	 Putatm0WcayTb0llnLHB7Gvq2qlDzDNaN1vjCd6M9onuOKj7LisesJXOl8HRyn0ibifv8
	 q4Y1li73CUZdItOmoahpFfMzSG4gRp5X117ZTXeST0Jr47/PpSSAshEN3Lwx8PVnkb3KK
	 iqvzjFlMt/mkPKeU0kNoqKpKD5WBXG8T4Ni9gu714rpNF/E5fLWXz3wORm0pKy+d2mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849246;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kI/R0U06XqnUOhBW4w8M82cQf9squkXeXVlE3AB+qmk=;
	b=oerr0sntpVBAy9mLqElS6a1HOUbS+QFIAGi/DRTA02OkBWKyvl5ezoB76mlfx9c6FG2m
	 Fdr8wRWtjkxrIQexTcEOMbnUnGNTwWLVPLVEvbMbGsJWKGvkBXifi3mJKtUk/rv6twD0G
	 Rq67mULXBgJEdghbLQf7Rqvziwdb169iJiA7IZ3nKU4wzV9v7aaWr4InWHKzV1NPjergO
	 z0sWVBzdpMlSG+8AKRAclXeeHqBpKI6EqmoYhJsHvvP/67TzIH88GLyBjITX7HdezaFUa
	 J4q7XFvMbWfq94do9HaZe+cRq9KbsehKTuIxhOFO6JplZRpBzm/NPclAaVVIsC0oECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=csyFR1tC;
	arc=none smtp.remote-ip=95.215.58.130
Received: from mta1.migadu.com (out-130.mta1.migadu.com [95.215.58.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9002C606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9002C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=csyFR1tC
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xlE3j/5XFReioUCP0fgg94PfeSb1zWdoKCrn3FblR1E=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796849242; v=1; x=1797454042;
 b=csyFR1tCDtv5ooW/j7BjtA2iITzSaMXP2BHxEdSQDuHKz4ep/m69DEFmuXPmlxthC/EDmFLH
 TfOPbba2dyqNpMBrIevmnfoAkFrg5zzjx1rwRdnBZC+g4jtFFzdCS3HVMPusomAtQNj3QADuyA4
 Bb9DjhUzzFrbjvMQBTcezSGakVYOmuM6ctvLVT+UmLIvF54gPAcNVxGHm2TC3CXTUcb5rAJAcfc
 pjpoAPRKDDdCkjRG8KGsqrdJtY9jAyCEsb2O9iZzBf1GYH6aIYb7RpIdLKlow5v266TP8OX4UyY
 icfG8Ueb13K4aNIJMv21o5yBVioKkOB4ST37YFFQqPTzQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 21ecb9ce676c365b;
	Wed, 09 Dec 2026 20:47:22 +0000
X-Mizu-Trace-ID: 21ecb9ce676c365b
X-Migadu-Flow: FLOW_OUT
Message-ID: <e61c373b-c810-402d-9d22-3fb54769c47f@packett.cool>
Date: Wed, 9 Dec 2026 17:47:14 -0300
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/panel: Add atomic versions of panel ops
To: Zhongyuan Zhang <zhongyuan026@gmail.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 dri-devel@lists.freedesktop.org, ~postmarketos/upstreaming@lists.sr.ht,
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <fjrm77kea7efb3xpxsqajrki7uzlhvbtwfyjvgnhznt5pisjfj@tfkmlodkjpw6>
 <20261209200632.359421-1-zhongyuan026@gmail.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261209200632.359421-1-zhongyuan026@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 5:06 PM, Zhongyuan Zhang wrote:

> Hi Val,
>
> I'm working on mainline support for the Xiaomi 13 Ultra (SM8550). Its panel
> is a 1440x3200 command mode AMOLED with DSC and a Novatek controller (the
> same f0 55 aa 52 08 page select as your NT37701), and it has the same kind
> of per-rate DCS sequences. So I have the same need for the mode in the panel
> ops: my local driver is a bridge only so that it can see the mode for
> 60/90/120 Hz.
>
> Are you planning a v2 along the lines Dmitry suggested (connector state
> instead of the CRTC, migrating the callers like 5ade071ba13e)? I'd be glad
> to test it on this panel, or to help with it if you are short on time.

Hi, so Dmitry already took it over :)

https://lore.kernel.org/all/20261008-panel-atomic-state-v1-0-b157fddb8de1@oss.qualcomm.com/

That's the "v2". My current WIP 
https://github.com/valpackett/linux-qclaptops is rebased on top of that.

> One more thing that may be worth keeping in mind for the design. The panel
> is LTPO, and msm already registers the self-refresh helper on every DPU CRTC
> (for eDP PSR). With my bridge driver marking the connector self-refresh
> aware and switching the controller to its idle refresh mode on the disable
> that enters self refresh (and back on the enable that leaves it), plus the
> DSI manager keeping the link up across it, the phone drops to idle refresh
> about a second after the screen goes still and comes back at 120 Hz on the
> next frame. On a still screen that is about 90 mA less (-25%) than staying
> at 120 Hz, with no visible artefacts. For drm_panel this would need the
> atomic ops to be told about self-refresh transitions for panels that ask
> for it, while panel_bridge skips the panel ops in self refresh today. It
> would be nice if the new ops left room for that.

I have also looked at making self-refresh work with DSI, just recently.

I've actually needed a few fixes inside of msm, it was a bit more than 
"just" marking the connector as SR aware.

I'll make sure to post an RFC series soon!


Thanks,
~val

