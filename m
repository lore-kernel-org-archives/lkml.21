Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798858189;
	b=2sCk3WvLqaZg1NiB8yVzIKBSQZzRfMWsJVOfPL2OFOda1sswBpxDJmV4YH9wZmKNi/gf
	 L9oS0exnYwYrlcuPUnnAOFBc6O5qM01Tfv7Dt7OO3U0BF4wutBLzssmnplVVr8tDAynyW
	 +vZWhyAIBuQfhWNVuFNVEnIKHLuzYQG9MJVuikJdVDQXStlUYB05M8oNPY1V6xowSSSaP
	 ZfU/TlkoZ1sFiq/d5/0QgdRhsd2Zrfj8+XgC0cgRHHPXPr/n1t5aMBIuYQqiovnjftYPt
	 IxPEPHX12Ih9vVSTVO6yeJ6YldkZLvvqhlPtAH+N6eIrTpXxTvn5qBinNCXZcdH91UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858189;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oRtIHQNOMFGPT6NU0KB6I/1RUsGsPb9A62BLjOXeoLA=;
	b=aVEu5RojXo05W33N4+T8HndHWfAyLpMTf14qUDRt5OwshUMDwElbrInpKHU7D6ShLNYV
	 WLoBhRmXyI5HHpfqn0mw5YHzP12EZiCtA7NyMU5sed5MeYK0bPqB/cqGR5KwXdeb8W+Lp
	 6T38jFokUkqdDyGC1+eGlYEGl5NJ8cETwinlRTma9sRskVCzXTAIf/08LXC4tq8r6w77l
	 aeFqUmrQl/iDcLcv8GwdlpYS+GEzTpHrQsGB4BsoS7CxoELMPvy/hbl2DW2EYWXmIBV5s
	 3UwaeGTvrcd2gR1NCNf9Yy5LVbsERPy/LTiEs76KHXgFb80K2a1dVbCCpQhURIjTo0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UgKFEGq3;
	arc=none smtp.remote-ip=95.215.58.155
Received: from out-155.mta1.migadu.com (out-155.mta1.migadu.com [95.215.58.155])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A66606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 02:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A66606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UgKFEGq3
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=W2WeGyxaOXW/KZ4Xy6lMXLgLn9rtcOJXveTvnCYF4TE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798858184; v=1; x=1799462984;
 b=UgKFEGq3cvNMJ2jLtwuw/C7Y258qrWg+V4loe30+PK3Chx2UOwRpPZ3N75xJJQeOk7ai7ANg
 KnqhKAtr22r8LWv/2VapECHqf7u1wI7ZTtOHfTxJM/zS3CXJyCPqlckuHaowSn90YBtJD4SDvQh
 /NGt5UNjX5Fo0U1aOMjok23U=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3db25f7bfe2a4ae1;
	Sat, 02 Jan 2027 02:49:44 +0000
X-Mizu-Trace-ID: 3db25f7bfe2a4ae1
X-Migadu-Flow: FLOW_OUT
Message-ID: <4f7f004e-9ee7-49a2-a20c-144dc01fe1fa@linux.dev>
Date: Sat, 2 Jan 2027 03:49:39 +0100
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
Subject: Re: [PATCH 1/3] Input: ff-memless - fix live updates of started
 effects
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Ian Rogers <irogers@google.com>, Vicki Pfau <vi@endrift.com>,
 Roderick Colenbrander <thunderbird2k@gmail.com>,
 Sanjay Govind <sanjay.govind9@gmail.com>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
 David Heidelberg <david@ixit.cz>, Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
 Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org
References: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
 <20261224051820.3549373-2-dmitry.torokhov@gmail.com>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261224051820.3549373-2-dmitry.torokhov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/24/26 06:18, Dmitry Torokhov wrote:
> input_ff_upload() invokes ff->upload() before copying the new effect
> into ff->effects[id]. Inside ml_ff_upload(), state->effect still holds
> the old effect, so replay timing is recalculated from stale delay and
> length values. Calling only ml_schedule_timer() also leaves hardware
> running with the old parameters until a future timer tick, and dropping
> dev->event_lock before input_ff_upload() updates ff->effects[id] lets a
> racing timer or playback pass read stale data.
>
> Copy the new effect into *state->effect under dev->event_lock, compute
> the replay timestamps from the incoming effect, and call
> ml_play_effects() so live updates to a started effect apply immediately.

Hi Dmitry!

If I recall correctly you are one of input maintainers, right?

Dunno how much sense it makes for me to review this,
but I appreciate this mail reaching me as the rog ally additions
to hid-asus I am proposing are using ff-memless so I have read them.

The only thing unclear to me (but this a curiosity) is why you changed
state->effect into effect given the two are identical at that point?

> Fixes: 7d928a2b14ee ("Input: unified force feedback support for memoryless devices")
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---
>  drivers/input/ff-memless.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/input/ff-memless.c b/drivers/input/ff-memless.c
> index 64d7e670abd9..b772be6e5de2 100644
> --- a/drivers/input/ff-memless.c
> +++ b/drivers/input/ff-memless.c
> @@ -467,13 +467,14 @@ static int ml_ff_upload(struct input_dev *dev,
>  	guard(spinlock_irq)(&dev->event_lock);
>  
>  	if (test_bit(FF_EFFECT_STARTED, &state->flags)) {
> +		*state->effect = *effect;
>  		__clear_bit(FF_EFFECT_PLAYING, &state->flags);
>  		state->play_at = jiffies +
> -				 msecs_to_jiffies(state->effect->replay.delay);
> +				 msecs_to_jiffies(effect->replay.delay);
>  		state->stop_at = state->play_at +
> -				 msecs_to_jiffies(state->effect->replay.length);
> +				 msecs_to_jiffies(effect->replay.length);
>  		state->adj_at = state->play_at;
> -		ml_schedule_timer(ml);
> +		ml_play_effects(ml);
>  	}
>  
>  	return 0;
