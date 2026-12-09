Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812826;
	b=K3iRAqFhTZ8F6xZqpX7Wf7vHOrIVpSWnXStQU7PouOehXF65EgXmdehY/W3aPZm3hg5B
	 rHDElFlfu/59PQbax+I/qlexU08IU9uJZ+h2WWZyk+wqhOg4SPiWxF9Dvp/0CDXRlfdDj
	 SNVFJz8seQh5T4tdbJiHFMzj3pmPFSyBykWuE0Uawrt0vGko65Gha418PoiTWjEisuPVR
	 vyt5PoVZP8aFWDcNYZn3ngIKiwxLP8jLADz2GRN+cn/J+dtGn+a7ZKusUrAs1GkUZU1jz
	 5FPP2Ef4RvqVuxU3wrsohkjqcAsT4hNbH13xVktl6ADi63MV1mp90/WIuMJp0gpMIpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K8VKWdq6tsZ6hOcmuij2+wydsj0lhGcLn4CchHgHBNw=;
	b=xNXGcq+WbJSQJgAykpxXRd4yWp4O+VHIHvMfcYnuC3lmiWbHdYUhnFJET199jQRCt/OK
	 N37qBtoozLFhvtPrNxv8VO+nS/0O3WDoqJjNNM3AoIfhi9cpVb0sEglrxv2T70jLNvqWn
	 eMXZbWh9ZtURXMqtLyeIJoKM7Kq/FIC/FuCMv0N43uBMpnqtfXA4K37841RlPRgOi+tAH
	 74/uw7LhO3GIQkh0oUxIELNicSPksDTUUECzLsy9xrRXD+ljKeeDKFYbwELgNyOjWBUHY
	 D9eqWpY6E/RXw9lHOqdUV/5fx0Y4o+IzGLFxe/EFbj7+gvVFVoVoiRIMdHE34TN8rYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u46kLKR3;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E10606A698
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E10606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u46kLKR3
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso466390f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812825; x=1797417625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8VKWdq6tsZ6hOcmuij2+wydsj0lhGcLn4CchHgHBNw=;
        b=u46kLKR3DEgS7TCDYFHsg6/75DVBxQKyvmNfyklXBwxwVPsI01ejIJWrtUX5erzuFV
         dei361BUpb6m4cX3L+H4xd9kHiWnE8+9TiY8JpaDQFfeVNvH88NF+sR1iudCN56yY4S2
         QSQ1LbqHP3M95FewSKC9Z8eSC6udLPzDnWV65e3HEorgpiUELPW1BvaDvfO0/g9a9y4w
         RWCu5GkBZr3jQHl2H0OnhVVeVe9/KFPx91DDp3VlZje6VoT4XBERy6BzU5c+pSgfmoE7
         0tWCR+eUtEvJ5GGPvtw723UnaFKm9y30ibujUIRHfhwkut/FM05Wa9Pb1OC00bhcaE/V
         6vvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812825; x=1797417625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K8VKWdq6tsZ6hOcmuij2+wydsj0lhGcLn4CchHgHBNw=;
        b=p1R+9CZkUwhJ1ghmWWIvJk1XLSpOkJyFWK4+DPjtC9LqfO9CAZMS9sIaPUZBhLn3X0
         Vn/0roMRe728bEGTSdf8VWcT/HLKQ1ViF5/5DISLTHQyr3wGJs4lmHiTxaiqF6apGMh+
         ofh+Osf6VcXTviY4s63YrhSXSVF7pHaDq7zrwE0J8IlEsJhDZ9+rOS+iDdrNNG3Wg9OL
         AKPV4B+NGr791tQu98i+8+yv20n7DYtN4rBMmBomLV4PhXe6fKJMC7CtI2xn4868IBya
         lbBLQSW0o9+ZhwczXnhxdd7omWKdZU5w5DXwfcRHSmYcGd98+Cm+ZdyAG3JLvitH77EI
         /zvA==
X-Forwarded-Encrypted: i=1; AL+hErFljR8NQuKlQawqa5XR51pXFfHqWy+Q/I2kcXXbGSoWIdDdwLRo/v18R6tfwv04+ndefwMhE+g7K2UnWbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJzxQTCSN6oE/9if/rhELV7Pg7/WB+B3cpC51pIjowptMdN+lT
	DeSnYaDE+b59cEJZ/PSX+fLFUjgLHspz7tXrxsG4VwGWqu7Lfnp3US2v
X-Gm-Gg: AZFdTZdA91MinOyLwuB9S0Eh9bMq5V+aao+caYq9KBy9Rt889F5whfNB4Dymz8nQqQF
	LPtO83nEfea7KTFVqiq2WiEfj0WIXEKnN/PX2vEhVDI2fiW+bCCiL3dJxKEZvHj1j0v2FqODn+K
	Cn+TxIECkCTcFrWezrtivp7Ug7Ry0zBQTSmKcsjHNh0n7jaULBF7+uJJX6pZ76maoqfz2RJI1GR
	tjUdTGfMxB4vXDk33pSO+Fn5TFP7sOFAKs5rClJ6sjEKb5fSuqgJu8uQOZLu7Rk+E6N/fsBq+SZ
	ew8tqh2399Clnf/E9xYR/mATE2quB+7U8ciMkdYFh5vtEfoGQ2nSb4Rar3pu7IE7eDLdG1snZFJ
	+eVOEjP8Ua+585lebYXfSy7szIDnkL39j4SNCSyR72iuAQTQZJiS7Oide5WRjBD+qEmCBE9Vjgn
	nuzbqZ0FzrKjUmT7K/QoXpGoFrzX/g/XUuYCZhW3jXuJa6OJ/anDOT8Rd7/y2K4dK+JbsJONcm4
	r4ITwzV0W2sXQy1Fw2Y00x4939BbGMqeYS9WEnHDnFaCq89Qz6kIDAhh0gPiboWEDoyEuGwxiHE
	Tnv+osrwcNjnUOxwR6qYdvILu9UWmhx9VMC6DNAmMQ8gOTxOZ/dclyGuv/csRwkxULvK3+u/Els
	pY+3w0bF/2VTUi8id0oQ0MaT+NaxMXj8k/7KAZb7vb+7adgZ8VWgYV9EAkYB93EhfTTXyFLJavD
	XaEoJfbz21qeV+Ptd4RUniWExyoo/09Jr0grBJxWein6OJESFstqHVhP1TzRRBEW8MEJBCCf2jd
	7/wmEL/ipXhX9SiYVwsgxoyDhxmGbx4n8brXTmP
X-Received: by 2002:a05:6000:2997:10b0:48e:7508:bc12 with SMTP id ffacd0b85a97d-4e045b74daamr3324953f8f.10.1796812824566;
        Wed, 09 Dec 2026 02:40:24 -0800 (PST)
Received: from px13.tail3a7e86.ts.net (91-201-161-69.ip4.as24916.net. [91.201.161.69])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm5811042f8f.38.2026.12.09.02.40.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:40:24 -0800 (PST)
From: Lee Mann <leepaulmann@gmail.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	Mark Brown <broonie@kernel.org>,
	Niranjan H Y <niranjan.hy@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Sen Wang <sen@ti.com>,
	Kevin Lu <kevin-lu@ti.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Andrey Golovko <andrey.golovko@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] ASoC: tas2783-sdw: keep the volume settings across resets
Date: Wed,  9 Dec 2026 10:40:14 +0000
Message-ID: <20261209104014.24485-1-leepaulmann@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c04f287c-f4d9-4633-925c-1010e0b91b17@linux.dev>
References: <c04f287c-f4d9-4633-925c-1010e0b91b17@linux.dev>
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

On Sun, 25 Oct 2026 at 21:54, Pierre-Louis Bossart wrote:
> let's move all the TI folks in the To: list to ask for feedback...
>
> My guess is that this inconsistency comes from the commit a3b0cd6 "ASoC:
> tas2783A: use custom firmware", which suggests the use of the same
> firmware as Windows - but guess what there's no regmap in Windows, is
> there? By allowing firmware to set volume levels by bypassing regmap,
> there's now an inconsistent state with what regmap and userspace think
> is the valid volume.
>
> Possible fixes:
> - make all registers touched by firmware volatile.
> - use regmap_write instead of sdw_nwrite_no_pm for configuration
> registers managed by regmap.
> - add checks to make sure sdw_write_no_pm is only used for e.g. memories
> supposed to contain DSP firmware.

Gentle ping on this one. The volume loss is unchanged in broonie/sound
for-7.4: tas_update_status() still drops the cache before
tas_io_init(), and nothing writes the two volume controls back. On an
ASUS ProArt PX13 with PipeWire at 53%, "Speaker Volume" reads 200
after s2idle instead of 167, so the first sound after resume plays at
full volume until the user changes it. With the stereo fix
(5310547c148b) now in for-7.4, this is the one speaker problem I know
of on this machine with a stock 7.4 kernel.

TI folks, could you give your view on Pierre's question? In particular:

- Is the AMP_LEVEL (and DVC) value in the firmware file the platform's
  tuned gain, which userspace should not change, or only a starting
  value that the "Amp Volume" control may override?
- Would you accept one of the fixes Pierre listed for the firmware
  writes to registers that regmap manages?

Matthew, do you plan to respin patch 1, or are you happy for me to
pick it up once there is a direction? Either way I can test on the
PX13 (two TAS2783 on one AMD ACP link).

Thanks,
Lee
