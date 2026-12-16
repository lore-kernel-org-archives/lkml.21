Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412223;
	b=E/utv3BtfCS1vKSsO2VI2dfb1jtJA+U1e4cpkievCwqCkRDjxlMjbHFE0/FhZCKyhIQW
	 R76PIE0+Uv1Oj7yrq2UvT+O1yQJS4nzMeVZlTR+IvVukDs3DBAfB9QXbYPRJIrjfK6463
	 Rv4LkY9rQGI9Qs8bIc0Q+pR4XVbipRTIIObU1WBwQNJGV3ECfUJVIeBgTUzVWLA2jZ0gv
	 VQvKG+RGGUcyud1ehxjHncvyn02bYYRH/SHu/Mv+ZR634N88C7Mf84ePDLle9hyc4ro7O
	 PRKaptUi2kJEaljwqEsJlOllw4rIDOuG0GjHOgzfk5ueDhrUcMWZDTdqmt0NSk6BFTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412223;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=jVjdFS6TUx5/pv8vhW/yYlyApjWELwDLOnJalHcPZs0=;
	b=e2bIGz1HvJGNnGg1ohh5YWBTbF8a+RKi3MliBht9hnnTIl8qWBfbCB1v7WgMKSnQEbzR
	 Tm/6qYPWHyzkPpnGzZdZNbJ9EoMiyaS2g7pkZAqUNxh9Z+FDBp7iMsdLsI1Jh1n+gwBex
	 +2PrfvWeAIq6/AxTIF5hm0Ps+nfEHjuPaavuUJFVUc6V9s5Syk39WqVFK3whrjx3wmonW
	 B5sogIINzKuILLVmMhMk1KY5g4tRdSN0Fyry1ipSGTw4colS3utJbhLUaFg+87OGuIUBL
	 e9197sn7nQdjXCFyD4nB+UZTbpPhulWc6MtxygfMfyGlMTOeM2mxQwzuaqTNrbXk8iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=iR5Kt5He;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622ED606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622ED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=iR5Kt5He
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jq7RS5qxszMlL9;
	Wed, 16 Dec 2026 10:10:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797412217;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jVjdFS6TUx5/pv8vhW/yYlyApjWELwDLOnJalHcPZs0=;
	b=iR5Kt5HeFwLFOlUwvG1T3ZWESCUWtetwm8yhhNUwxNMJNEJAT8fdQhXkxxTr1MYhMPpW02
	icXp6D7EtCxUOgvBHrYApw2qdbv+Ift2NFF2ujR/wJJ0TfFpmGNsietAtwiFMcIjIhegQZ
	JKXWrdEQTeoPidRr5PPqKKuOB3Zjpa1eJ5Ji2Q9jtZcCLi93DaJ+6d27uRttmdIOVARH4B
	dqARbLXMevMLkSLWbfU8dvWvgSC2tuCpgegdlVGgiW7VmVf4Bi2PZG+zU7jOp1d7QQn8IL
	tnl8CItmJN/JvPLUZ8NbfsQcGfzCEUWRO5Smlnvg55sDbpaOSQWj8tseV9a68w==
Message-ID: <a9f7a0ba-b1b4-450f-8001-205a3259751f@mailbox.org>
Date: Wed, 16 Dec 2026 10:10:09 +0100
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
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
To: Maxime Ripard <mripard@kernel.org>, andre@nadox.se
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat>
From: =?UTF-8?Q?Michel_D=C3=A4nzer?= <michel.daenzer@mailbox.org>
Content-Language: en-CA
In-Reply-To: <ayFwANyYfKsZjL6X@houat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: fc6105b1925962b4a7c
X-MBO-RS-META: hdbsuatyeedi8eie7cqodub3pauoyigm

On 12/15/26 17:54, Maxime Ripard wrote:
> On Tue, Dec 15, 2026 at 12:09:50PM +0100, André Jerleke via B4 Relay wrote:
>> From: André Jerleke <andre@nadox.se>
>>
>> If "max bpc" changes, connectors_changed gets set, and that always
>> causes a full modeset. i915 and amdgpu compare the old and the new state
>> and skip modesets that aren't needed, but they only clear mode_changed,
>> so it doesn't help in this case.
> 
> Then it might be what we need to fix.
> 
>> KWin changes "max bpc" from 12 to 10 when it starts. The internal panel
>> of my ThinkPad X1 Carbon Gen 6 (i915) only supports 8 bits per color, so
>> the output stays the same. Still, the panel turns off for about a
>> second, right before the login screen shows up.
>>
>> Set mode_changed instead, like drm_atomic_helper_connector_hdmi_check()
>> already does if the output bpc changes.
> 
> That's not the same thing though. max_bpc is the upper limit userspace
> sets. output_bpc is the actual value used.

If max_bpc is larger than the current output_bpc both before and after the commit, as in the scenario described in the patch, can the max_bpc value change itself actually affect anything?

If not, setting connectors_changed = true only if either the old or new max_bpc value is <= output_bpc could be a potential solution.


-- 
Earthling Michel Dänzer       \        GNOME / Xwayland / Mesa developer
https://redhat.com             \               Libre software enthusiast
