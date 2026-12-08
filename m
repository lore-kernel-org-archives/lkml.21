Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698857;
	b=vyrOayOBWrnAubI1ZC9dpFsT3ubB/SAC77TNhKURle2jgDpDrzSpwy2nunx4SboCgUtu
	 Df9sGTrMq/NMJu60WIMHp5990Pw4cZpQJJShRGmncLMIcQeDrWAWC3dfO7xPDKV51F4Cl
	 455hxowDWk+kjnO9s44gmjb+dbX+HiUDis9tJ2lkTHHrlI2qMHKUtffafYQKhsq9TG+rw
	 x4I0mmEHSo6YDlgq/vFpjuvSC+IVIXi7GLo7+J8Tg0yf6aUjAKa7y1KYi6MXULUW6TKcJ
	 3KqyS6UZq07+e6XJd1grJBIUtc0nHY4F3PrTuZutGmS2s9M/0Y+K0ElvKj3fCGfZDVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OjWVYf3ssgtMJd7J1leSa3tZAmJ9LiS6TF3mCQJaAoo=;
	b=WPYha/i9MBHmPp8fp4r2qH9fgccAtNq9CnfsEFGMUB2KQ+Bh5gQuLfuSiK+LZXMQKmE/
	 ICh+9qHj0X6E/IF4KBaug5ao2FLiXEmVUc9LyaCKjG2PEM0vcMpMJ9ylR2vOlljzC1XEA
	 9y03WuGsnOwcdsOe6dDf3CvNemyd47LgS0RoDui/fvOfIhgEdtMSwvspo/3Q3yskFXeH2
	 HDZ9xrE/6b32rDuwLorrIA9BomXgZciyrGw7yc9jDa3BbWvcQU3WSJlCU1Zl3N9p4aHOe
	 Uqye3rYXhFej0rNND+NtUD1pfjcYTv94P6ZE/KRxllRD7RQ9fkGNIX3JAUx5mUqT7ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa0UwdrN;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8F6606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF8F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa0UwdrN
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86408192288so415404a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698856; x=1797303656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OjWVYf3ssgtMJd7J1leSa3tZAmJ9LiS6TF3mCQJaAoo=;
        b=aa0UwdrNvF/HYWfa64C/oSZZh7/IY4T1XnNy6xAOBt76ZHtiquSgxNAJbhWJpcFlH/
         VxQzPcaT/pn5jA8qSgGlMYv+fjYVUPZ9pQePOGUgkMBKwmlw3XAir0Mysxx8ayLVbatH
         bg7u/YUWD+Wy7KUHG2gQAui+OnK5SLvnP7dQO+1011JpgkMQZZiShJZ5FztoFtf2fbFW
         yKFfBU1FdIBVUJtSj/6f2EdTtgrF2oU3Gd30RPGq7sz3wNVe7KiFjSwfkQeZLST7N7AS
         N2cSnexoJ1rTGFqj+CeXZvHkGWmPtnCU2iniIFcqgUM5PyonSb79jvGRUihY7B2+nBcF
         LdhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698856; x=1797303656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OjWVYf3ssgtMJd7J1leSa3tZAmJ9LiS6TF3mCQJaAoo=;
        b=VWNuoISOHqzg6Xk0bLfW5SfX/gYAIdjTL/NCjnQfdPBisyixYT6kl1ve4za0pqA5Zo
         N3J3IwPIfXu0YInTVD4BSbaqxgSHydYqlVgF7vSzW6sPTkvT1hxbMocjEVhxK7w+lXum
         UVsUNKFa4FlnZ0RX8tpKYh29RwWSorsvqAJT1cs+Mrcb7zDt+GgBtrTXXPvK6jBBfrBi
         z9JbrM0GLsZCtzehQ7ZAeLb/rO+FPT9XewKQCiJi53vHGQoHACLPB9FWi72+hTGHjjgU
         8pug6lP5Uq+zGt6hpiS5AmfCboKCnpmyyieXG9e5fKfOgoibB+8U41FoG6+KKPcSzl2b
         cMxw==
X-Forwarded-Encrypted: i=1; AL+hErG88IEa9qCXyknfBZ1B+YcTo7C8fS+KTw/Kw3k5NcINT2KAvsJIJR84gUKMp2K0vhJGy9W32TC9qRb6s4I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9K4gup/Onkoe0X6Wem8xtjVDPuzFKr7aHvCfw1XLyYuBlRtL5X
	8jVa5fWApG6oFWyODcuHN3XTvXS1NBpI0WhbS3R1kL7jnx0loAyhw57nvoLeRMU0l34=
X-Gm-Gg: AZFdTZdsUS3L3ZfM9zOP6/ZqKjorMUgigGmVO6aaHZ3KpZRTfRPOiDO5MxT4G+kbJme
	f+gf7ythocfZmcxmiLTiodNld/STW6R2m6poIRkPPQGB9RZGN3Brd0u14WhTSEGvHusZQOCK6Ry
	YpzLHH+DOigV7RbE2Kdy1brYwDcVI5O+q6yZKVRnveeyB2jfj3YhvYliVv1mG62AgEHPtRhus58
	34tQOoXYFtLbt2l2EJTXkq5FQuEpZtIxG9aBr8hiMI8I1MsymD8Kq0jT1k+p2ZxwYfSzQ34Dkcn
	6ZeyRUESjSscAmpn09Y5YeuKU43MjLN4DAGCVHvt5f3wAtLFmnt0Tql/tYBcGEzJJ60itS7h291
	LCTftftp4DEyMIhjbNM98wwljG1VtdvkX/4tbcX9iiDt8TWbozrqHRn06R0XQksBW6RNIh4f1Ch
	sJsBJ7jtUzzWYPS1h9jM3FSANzFLfnCm3asgyMcpkEigsRmPqeESZePYnrlTdzfV0y40JUr+A4R
	DDsJkvgaXuXwxwC6zDnjMdyq68M6DVNn+OQKBrs1KsZbQIKRrR/XxwG/+RHHW6JKLHL0k3GvtOH
	SZOmULREK8wW+niBc4dwYxvHMGmyWT2NaZO1fGRLGEgmsFU=
X-Received: by 2002:a05:6830:6410:b0:862:a575:22c1 with SMTP id 46e09a7af769-8642a2c6e7cmr1262260a34.22.1796698855561;
        Mon, 07 Dec 2026 19:00:55 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm12362054a34.18.2026.12.07.19.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:00:55 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: Re: [PATCH v3 00/21] ALSA: usb-audio: Audient driver and iD14 MkI support
Date: Mon,  7 Dec 2026 21:00:42 -0600
Message-ID: <20261208030042.3750404-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axb_SuI8Sxm0g1QY@khmer.arcnet>
References: <axb_SuI8Sxm0g1QY@khmer.arcnet>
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

Hi Christian,

Thanks for the answers, and for testing the series on the EVO4.

On Mon, Dec 07, 2026, Christian Ruppert wrote:
> Not sure which one that is but my preference for this kind of things is
> generally the most generic implementation with as few special cases as
> possible, even if it means some additional reading/writing after resume.

Sorry, I was not clear. The simpler version cleared the mixer cache
and sent FU 12 again, nothing else. I kept it small because the
device's own driver on other systems writes nothing at resume; there,
an application writes the saved state each time it starts. On Linux,
the usual udev rules run alsactl restore only when a card is added.
When a resume keeps the card, nothing writes the state back, so I
agree that the driver should.

So v4 patch 22 now does what restore_mixer_value() does for the
generic controls: on resume, it sends every cached value again,
readable or write-only. It has no flag or special case per control.
On the EVO4 it writes each cached mixer channel. On the iD14 MkI it
writes up to 13 write-only channels and up to 56 mixer channels. Like
restore_mixer_value(), it also runs on a runtime resume.

Each write can wait for the USB timeout, so after the first failed
write in a resume, our resume callbacks send nothing more. Each channel it
does not write loses its cached value: the next get reads the device,
or returns the init value for a write-only channel.

The callback takes a mutex of its own, and our get and put take the
same mutex in place of mixer->lock. The reason: a generic put holds
mixer->lock while it resumes the device, and the resume calls our
callback in the same thread.

I tested it on the iD14 MkI across a system suspend that kept the
card. The callback sent all 69 values in about 23 ms, with no error,
and no value changed. With a test-only build that fails the fifth
resume write, the callback sent four writes and then nothing more, the
next gets on the mixer read the device, and the next resume wrote
only the cached channels. I could not test a runtime resume, or a resume
after the device lost power.

> IMHO, we can also submit this as a follow-up, no need to include it in the
> current series if it's a separate patch anyway and the bug it fixes is
> rather cosmetical.

I'd like to keep it in v4, if that's OK with you. Patch 21 drops the
restore that the generic FU 12 control did on resume, and patch 22
gives it back, so the series never loses it. Could you test v4 across
a suspend on the EVO4? Your Tested-by is for v3, so I will not put it
on patch 22 until you have.

> The fix would be to move the set_bit to before the get (and also set!) and
> clear the bit again in case the operation fails, as so:
> [...]
> What's your opinion?

I agree: leave it out of this series, and fix it in all drivers in a
separate RFC. Your fix looks right to me. Patch 22 already clears the
bit when a write fails, so it fits.

> It's true that patch 14 could use some more explanation of why caching is
> important for the iD14 driver (write-only values) and also that it was
> previously not implemented because all EVO4 values are readable and most
> are volatile. Let's also add a note that the bot discovered the race
> condition on elem->cached which will be addressed more generally in a
> future RFC series.

Here is what I'd add to the patch 14 message, after "In preparation of
id14 support, add control value caching.":

    The iD14 has write-only controls: a GET on them stalls or returns a
    value that is not the control's. The driver must keep the value it last
    wrote and return that on a get. The EVO4 did not need a cache: all its
    values are readable, and most are volatile.

    On the EVO4 the driver now caches the mixer. Cached controls lose the
    volatile flag, a UAC2 status interrupt clears the cached value, and
    mixer->lock serializes the transfers and the cache.

    sashiko-bot found a race on elem->cached. The status interrupt clears a
    cache bit without that lock. A get that reads the device at the same
    time then sets the bit again and keeps a stale value. The generic
    USB mixer has the same pattern. A separate RFC will fix it in the
    drivers that have it.

The second paragraph answers the bot's other point on patch 14 (the
EVO4 changes). Is that OK, or would you change it?

> I'm not certain, however, what details should be added to 3, 4 and 5
> without making everything overly verbose.

I left 4 and 5 as they are. With the Fixes tags, patches 3 and 8 get
one paragraph each, so that the tag has a reason. Patch 3:

    Move the access flags from snd_ctl_evo_info() to the control template,
    so that they can include TLV_READ. This also fixes a bug:
    __snd_ctl_elem_info() replaces uinfo->access with the element's access
    flags. So the VOLATILE flag never reached user space, and with
    CONFIG_SND_DEBUG the assignment in the info callback triggered a
    snd_BUG_ON().

Patch 8:

    Before this check, a short read returned a partly uninitialized buffer
    as a control value, and nothing detected a short write.

Patch 10 stays as it is, as you said.

I'll send v4 when you are happy with the text above and with patch 22.

Thanks,
Will
