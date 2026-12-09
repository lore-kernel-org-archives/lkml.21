Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818835;
	b=5sDF7p771P1tatmNf9j7kapKyh1Deqjp3W29f+EWiTfVe5vPmZnpby2P1fWY9VpEwOU6
	 tNfCi6GO3pevrhKax++JlmKJZMQyGLcqrdIAAwIytjv/URaU38Wfu8IjwN8uBJrPpqFZN
	 w+zWcAYTqUTyBk5gPVpvSVw1HfwWjbMLiCskGaiFOXEiJwlf3/gkiRp4BfEfpV7NrkpxO
	 5ixbsQw9takaOcgwgKYZSFW/OFuOeMisfManByc2APBsMwJ0JSDRgDOcKVttYzSovNWGp
	 VfVZl+pcjub1bL9e1e1YMQJ5IXFfh84LUsBbKL5BKbhyILu8ts+I/+s9mGRZ9915yTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818835;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nhRwXI9uX4d/9/tTSwchaT2OKxfZln9IE90bxl7jAC8=;
	b=s9Nzf0HHsoFdYVNwEAC9/978FjgX/ECe8P4S5uvZ1Ya41P23AzHovyUpZz8Yld7zd5Yp
	 7Unb2AT69avkFnD2VtKF38OyfBRFul/6FgrWhfpfcY9wCzELgyrH2F5o+3Wu15ohqrJae
	 qvNOS8H/Dzg3dPLWCfOLrRh8XiCThJftFPnkRgyShpHC8c17Ji5j1emNi6TlWceI3v3a+
	 kLIIaSrOFFlSraYNpGSlq3DBBhPbFZUnOhM4oPs0T1sNCYWj1FwgberCRoSdLmwK5ZmPn
	 uVgQU+vnpKVg2M2D3353sB8GIWeX7PdQcZfAl22MwRv6k1XJTo+tsvokH7sDXoq2Zzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cG5dVmaf;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2900606A32F;
	Wed,  9 Dec 2026 12:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2900606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cG5dVmaf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796818832;
	bh=97zEWiE7YQ3avb0vArMNLejEANYWPkTjzWfb1ERFyD8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cG5dVmafNaC3JWfg95tXAijkDa1zkhfnaI9ENwmxlpGUes+/SwJYb2q4ws2Lpl5js
	 7jcgA7QwnONmfORmZnQPWAO2IWxoLXWjyIkcGfNe2AJ9aDjQXklyZRl/tWFFALWk+x
	 KGTLmMmx+0bsyNl5cbnq4emH+tPZ25UCHY7XUdYhkXW4ThaFQxtaZac5L6BHm6tr/l
	 u3VGgI9a4ViKNh1bQFMAcHmo+qhRPEDGlXfaT7MJkgSIHFlrrKL1INyKFZLvRdaJ/F
	 kUU2w25y9f5YSOcUWKRyFzFpUZ47sZN7Qz6RzjxzR59GipEpzBihi2j8Cb+qHnl95p
	 e409yAwskF06A==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3A1C317E0549;
	Wed, 09 Dec 2026 13:20:32 +0100 (CET)
Message-ID: <23a116cd-f489-4099-b787-0aa0678c81a9@collabora.com>
Date: Wed, 9 Dec 2026 13:20:31 +0100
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
Subject: Re: [PATCH v2 38/46] drm/mediatek: Enable bring-up of
 multi-controller CRTC paths
To: =?UTF-8?B?Q0sgSHUgKOiDoeS/iuWFiSk=?= <ck.hu@mediatek.com>,
 "chunkuang.hu@kernel.org" <chunkuang.hu@kernel.org>
Cc: "robh@kernel.org" <robh@kernel.org>,
 "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "simona@ffwll.ch" <simona@ffwll.ch>, "mripard@kernel.org"
 <mripard@kernel.org>, "kernel@collabora.com" <kernel@collabora.com>,
 "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "conor+dt@kernel.org" <conor+dt@kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
 "p.zabel@pengutronix.de" <p.zabel@pengutronix.de>,
 "airlied@gmail.com" <airlied@gmail.com>,
 =?UTF-8?B?SnVzdGluIFllaCAo6JGJ6Iux6IyCKQ==?= <Justin.Yeh@mediatek.com>,
 "matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 =?UTF-8?B?SmFzb24tSkggTGluICjmnpfnnb/npaUp?= <Jason-JH.Lin@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-39-angelogioacchino.delregno@collabora.com>
 <17aec3bcd6ace7f32b4196cd7d4beac7893f4057.camel@mediatek.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <17aec3bcd6ace7f32b4196cd7d4beac7893f4057.camel@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/9/26 10:21, CK Hu (胡俊光) wrote:
> On Tue, 2026-07-14 at 13:44 +0200, AngeloGioacchino Del Regno wrote:
>> Introduce support for actaully bringing up a full crtc path that
> 
> actually
> 

.....snip

>> +
>> +			/*
>> +			 * If this is a multi-controller path, link the follower
>> +			 * with the leader controller to make sure that any call
>> +			 * to Runtime PM acts on both.
> 
> Neither mmsys_dev nor mutex_dev has do pm runtime function.
> Remove these device link or implement these pm runtime.

There's no device-specific one, that's true - however, the generic one still stands
as this is used to keep the power domains on :-)

Cheers,
Angelo

> 
> Regards,
> CK
> 
>> +			 */
>> +			if (controller_priv->mmsys_dev != mtk_crtc->mmsys_dev)
>> +				device_link_add(controller_priv->mmsys_dev,
>> +						mtk_crtc->mmsys_dev,
>> +						DL_FLAG_PM_RUNTIME);
>> +
>> +			if (controller_priv->mutex_dev != priv->mutex_dev)
>> +				device_link_add(controller_priv->mutex_dev,
>> +						priv->mutex_dev,
>> +						DL_FLAG_PM_RUNTIME);
>> +			break;
>> +		}
>> +	}
>> +
>> +	return 0;
>> +}
>> +
> 
