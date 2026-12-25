Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798167336;
	b=rGW9yU4jVw5i2UuVil3CSWWZ49D8E1SSVC6XQti6ZWBi3vfY0ULf1DOlMLt7DZrz4Wo+
	 zQyDAekRTOUoeKO/jeWAp+kWwLrMCpnJ6utPaCbZIW5Y9np+hC6c+bPUMwR/fFpnQW/kl
	 m2UxSWK96FisQMiFVU2ic5OeYFWsa0i1stHurlXr/bbTAnSOv3I0GvnNKbRBvoFPmDv7H
	 vn/j9ZSpN7TJosyh+GkgEEB6IkeboaWPFB4uwsFhSRyljAddSQmi96Gs2qb99hvrOEI2O
	 vRfiMFKiD1v+Yn0Sp0LOrXz7vG0Er1uYZtdmxxJCFFWqafBlPTCALlnAim1HrtfbQZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TOO6tv4r1cqnUdYyzVvYoBQk39aY2YH+HbAEu0m7D5k=;
	b=B8YTfVzu0mOCmbizfb6tDRFXaEtAtptqY3dsV12LFu1EnwWDDCZ79CkfQcMp33FiNfpg
	 99FryhtVenVLusnQSWKCCee8pXz+jkbX2BU4Nj7q8a9Y7HfzYKYvTqLMB5MGTc0bwV8jH
	 xCJzyT36mfvY8IX2xNfIbl+IP4tubhk5eAJz72e6hyWvEHih8PrlW9gGyeFTII95vHLzM
	 jPOCU1eu0Pj8DH4ES1uwTVKC/YR3SLJn6cxeI9U4Lw8Qld0w/HM2m3cJhq6AAWZK72pBi
	 AwZTaBIXbVjVzC4QfD4pWb4oT4iH5qip2P5SeRqN3cw/dduXjonb86mixdzgT3iBhkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZnmyBVZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E54606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E54606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZnmyBVZ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so3987524eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:55:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798167334; cv=none;
        d=google.com; s=arc-20260327;
        b=hoOhRV+I54Thh2Vf0h2+GkrN2tKHdSdW83skJTY1Gw25P+Qazb+YjXCNgKMmlNCFje
         /4PsB03E8hJ1+JVZYi4wTXjqUtYLTCzHg7vWsMBslX6mDCnlG9ZNCArC+MxNj46mYjZu
         42w1m3eXc07IkxKLcE23slb36zn5DZKTGWMQ90IWrvd3NWJ141FC8AmAylX6XT0gn+/p
         5Q3j0r3ShB0GMM93mlWmqkErHDkR1W0ongwODzVKFdqmvNYyfApNFRUGNXi0VUaTDhb5
         Q+Z/iujLRQ2DDv3HL6oHrH6XlTii84U3OSD9byYX5GxP9bMn6wPGQUFEvPDlc0IV50EQ
         XFtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=TOO6tv4r1cqnUdYyzVvYoBQk39aY2YH+HbAEu0m7D5k=;
        fh=n34NyOqXW7qiT5EVnPgo5BNiCZRl3cGp+nr1S3diYYA=;
        b=GG7GMGyKBfwDhFeIYCPUPLgFwZgGZLT2ubgRNkKdjxWyEqLl0mUBPQpiQlpA/2GTU2
         Fap1BrdFTepffbUTpfzDqCdfexrtcdvHJhpNYEQYdlmULVI2ief4I4BGMSpao09AAatd
         gKUYYzed05VEOVOsTxu1ESJK1ymB3GRi6PEg88sy+erdczi5zr7XyBo+6hBNMvRbsVK8
         Ju3LOw0m0Z53yh+m4ubvPFO0YyY4+opAngRCxFim3Or5vFEa++s4dR/mYQ1aCOXibPfH
         cHlkOvKP6T7kgteQpy9LRzWsUGNrC9jKjF627ivDu44NmBZpzvo6kE0wsLxat1mm0pzA
         40pg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167334; x=1798772134; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TOO6tv4r1cqnUdYyzVvYoBQk39aY2YH+HbAEu0m7D5k=;
        b=vZnmyBVZCfuoSELXv21CB2TVmuRFUrhc7cogOTxXMo+JvDpCTIIYSr3Ujt7nVgQi1O
         SFr/0L/rnUVBDve9WW5bqPOg9hqpOmpjcefxTZ/8WtUZllG4Xn5kHXqOUd9dooJxArGs
         OohQCOFDZ8oZJR0J0hQvKsirvfvSElMc89/AQ19b2A8isjAX+9tTdD/A+t752/pfhqhY
         ruU6jyI0RyEzzN2FwAmVhOE99wByeEEQq6Eu5mWb8+D7N3gc5CTxXCT9opMlsMrMa78e
         wrkbJsc4MbFtWVw3BtsM3kIfkjJYqSmEJxebaiPApTEcKIscOxnxLqWDmTW0WbuknrIW
         Rzww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167334; x=1798772134;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TOO6tv4r1cqnUdYyzVvYoBQk39aY2YH+HbAEu0m7D5k=;
        b=PYAlFUfXM/s2tFlpB0CrbwZxRcE5EzY5q+hhb9S2xdyCCWlDVLYnyGmIWfa3xz4JD6
         5PK6/4lw9e2c8QEQTuILsmhY8rv7Pbou8ZhDpzTptSbHsHLVqfxb3k95lbBXWkk9k+Mr
         LqxnN83nRkVWOLqsnGoLvabG29z+WoAbzglvFtYVQaInFo6vLVCrHIE4HUIulPJNf0Rv
         pILswcpXopRGvv1tUfRF8k5YxXWcKX8p1LH7Ryif5OU/LIRq0wae9pTkE7yQBkQ/DPMp
         0gAuGojYzuGS/QbRT9T/W6s0TuOXiblaOJhJ1sSyeRX+L3ryh3jGrWTKKXgdHlLRcwiW
         g6JA==
X-Forwarded-Encrypted: i=1; AL+hErHBg22jRW81wyqsEvxg5SY7uI7MoRZtX2YKPwaWFBqGHlcb2e8THXjlEisNDilsuF8MuS+aMlJUWEX9WwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl7w/aBCyJQzEmhvPVeQfVudwIpLUdAWNHGYPY+Zax1jh4D+/m
	D5WmfrCLDy2QhBpBQI3pSZ9/zKrDaJQnl7VMMb5LAQiaYEBE54zqEJKkVSZpJgQBPO+VMdDvUNV
	vQFY5uW4v98DWAwqR8vo8nw3ZSMVZjyw=
X-Gm-Gg: AZFdTZdYj3ql2RQBPST7t58ay2xqDZF7ygumZpv+PEMrb0qUTd/4VfOIFRd1TcTcvBQ
	79uBxwGVkUnrwFCYPzqOjU/R49ec/PAPWMhsplMzPgCD2rCkise4TNpS8VJly3VLmpy0qAb+2dT
	2V1S6ffIeygYzeZLa+Vv4Pr8gkac7UznOHvZU05dF1OpdF4Snmkmuu8rWM/iXUfRPJNdYm/N0Cy
	f8kQnOnF2wv+kovkisOssdZrxY2rbn7CPePHiQha9m0/3rAgf/EhE25dFRjM3nnF6FCueVNKfhm
	LIB1wN9ScS3z6Nyjs+B7zCVROVncK4tbxwi+O29d3lSnRI0dhJvFE1MUpjFiJpYq+NYQXJECFG4
	9drZvc7uRDLWJQeh/uQg76pQj4qKnUvxSHGYgCmuftB/4PQRymlBT7xFS9Q==
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id
 5a478bee46e88-38b27960634mr15983687eec.32.1798167334404; Thu, 24 Dec 2026
 18:55:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 25 Dec 2026 02:55:33 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5qynT3dlbg==?= <bobodcf@gmail.com>
In-Reply-To: <20261225020056.40918-1-danishkhateeb03@gmail.com>
References: <20261225020056.40918-1-danishkhateeb03@gmail.com>
Date: Fri, 25 Dec 2026 02:55:33 +0000
X-Gm-Features: Aa3M54qTgsG5miTlUEn9DPZvn9xLVs-_nx5vvyYRFlVqJ-2HDvVDroY_Y9VT1Tg
Message-ID: <CAOvpnj8A9qzVnBtOZ9t0xsRSc_MWWH8ydgVtNFerjfARjB8BDQ@mail.gmail.com>
Subject: Re: [PATCH] ALSA: rawmidi: Don't send data before it is copied from
 user space
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Danish,

Thanks for looking into this and putting the patch together.

I applied it as-is to the Ubuntu 7.0.0-14.14 kernel sources, rebuilt
snd-rawmidi with and without the change, and re-ran the same SysEx
workload on the QEMU USB/IP loopback setup from my original report.

It fixes the corruption here. The results below are from six paired
runs.

                            Before          After
6-byte writes               94/3000 bad     0/3000 bad
Whole-message writes         0/3000 bad     0/3000 bad

Each batch was 16 SysEx messages (712 bytes), and every RawMIDI write
returned the full requested count. With the patch applied, both the
decoded usbmon data and the gadget input matched the original data
byte for byte.

I also checked the performance impact. Average batch submission time
went up by 0.6% for 6-byte writes and 12.1% for whole-message writes
(roughly 10 us extra per message for the latter), while round-trip
throughput for matching batches stayed within 1% either way.

For full disclosure, I used ChatGPT-6.3 Astra to help with the initial
investigation, code review, test implementation, and analysis of the
results.

Tested-by: Owen <bobodcf@gmail.com>

Thanks,
Owen


On Fri, 25 Dec 2026 07:30:56 +0530, Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
> snd_rawmidi_kernel_write1() marks space in the output buffer as filled
> and drops the lock before it copies the data from user space. If the
> device is already sending, it can send the old contents of the buffer
> instead. This was reported as corrupted SysEx messages with USB MIDI
> when they are written in small pieces, but large writes are affected
> too.
>
> Copy the data to a temporary buffer first, and then to the output buffer
> with the lock held. A write() that fails with -EFAULT now sends nothing.
> Before, it also sent old data.
>
> Fixes: 81f577542af1 ("ALSA: rawmidi: Fix race at copying & updating the position")
> Reported-by: Owen <bobodcf@gmail.com>
> Closes: https://lore.kernel.org/linux-sound/CAOvpnj8nB7sYR_EFw2Oc_h3RVY6s2trNY5_UePqmM3yw2eCT7Q@mail.gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
>
> Notes:
>     Tested in a VM with KASAN and lockdep, with f_midi and snd-usb-audio
>     connected through dummy_hcd. Batches of 712 bytes of SysEx, as in the
>     report:
>
>                                   before          after
>       usb-audio, 6 byte writes    32/2000 bad     0/2000 bad
>       f_midi, 6 byte writes       26/2000 bad     0/2000 bad
>
>     If the copy from user space is made slow with userfaultfd, the data is
>     always wrong without the patch and always correct with it.
>
>     Blocking, non-blocking, O_DSYNC and O_APPEND writes, the sequencer and
>     amidi work as before.
>
>     snd_rawmidi_kernel_read1() has a similar window, but only when the input
>     buffer is full and data gets lost anyway, so I left it alone.
>
>     Owen, could you check that this fixes it for you?
>
>     An LLM was used to help with this patch.
>
>  sound/core/rawmidi.c | 45 +++++++++++++-------------------------------
>  1 file changed, 13 insertions(+), 32 deletions(-)
>
> diff --git a/sound/core/rawmidi.c b/sound/core/rawmidi.c
> index 630d9fc8e9da..88a4b80cc679 100644
> --- a/sound/core/rawmidi.c
> +++ b/sound/core/rawmidi.c
> @@ -1571,17 +1571,14 @@ int snd_rawmidi_proceed(struct snd_rawmidi_substream *substream)
>  }
>  EXPORT_SYMBOL(snd_rawmidi_proceed);
>
> -static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
> -				      const unsigned char __user *userbuf,
> -				      const unsigned char *kernelbuf,
> -				      long count)
> +long snd_rawmidi_kernel_write(struct snd_rawmidi_substream *substream,
> +			      const unsigned char *buf, long count)
>  {
>  	unsigned long flags;
>  	long count1, result;
>  	struct snd_rawmidi_runtime *runtime = substream->runtime;
> -	unsigned long appl_ptr;
>
> -	if (!kernelbuf && !userbuf)
> +	if (!buf)
>  		return -EINVAL;
>  	if (snd_BUG_ON(!runtime->buffer))
>  		return -EINVAL;
> @@ -1594,7 +1591,6 @@ static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
>  			return -EAGAIN;
>  		}
>  	}
> -	snd_rawmidi_buffer_ref(runtime);
>  	while (count > 0 && runtime->avail > 0) {
>  		count1 = runtime->buffer_size - runtime->appl_ptr;
>  		if (count1 > count)
> @@ -1602,42 +1598,19 @@ static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
>  		if (count1 > (long)runtime->avail)
>  			count1 = runtime->avail;
>
> -		/* update runtime->appl_ptr before unlocking for userbuf */
> -		appl_ptr = runtime->appl_ptr;
> +		memcpy(runtime->buffer + runtime->appl_ptr, buf + result, count1);
>  		runtime->appl_ptr += count1;
>  		runtime->appl_ptr %= runtime->buffer_size;
>  		runtime->avail -= count1;
> -
> -		if (kernelbuf)
> -			memcpy(runtime->buffer + appl_ptr,
> -			       kernelbuf + result, count1);
> -		else if (userbuf) {
> -			spin_unlock_irqrestore(&substream->lock, flags);
> -			if (copy_from_user(runtime->buffer + appl_ptr,
> -					   userbuf + result, count1)) {
> -				spin_lock_irqsave(&substream->lock, flags);
> -				result = result > 0 ? result : -EFAULT;
> -				goto __end;
> -			}
> -			spin_lock_irqsave(&substream->lock, flags);
> -		}
>  		result += count1;
>  		count -= count1;
>  	}
> -      __end:
>  	count1 = runtime->avail < runtime->buffer_size;
> -	snd_rawmidi_buffer_unref(runtime);
>  	spin_unlock_irqrestore(&substream->lock, flags);
>  	if (count1)
>  		snd_rawmidi_output_trigger(substream, 1);
>  	return result;
>  }
> -
> -long snd_rawmidi_kernel_write(struct snd_rawmidi_substream *substream,
> -			      const unsigned char *buf, long count)
> -{
> -	return snd_rawmidi_kernel_write1(substream, NULL, buf, count);
> -}
>  EXPORT_SYMBOL(snd_rawmidi_kernel_write);
>
>  static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
> @@ -1648,6 +1621,7 @@ static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
>  	struct snd_rawmidi_file *rfile;
>  	struct snd_rawmidi_runtime *runtime;
>  	struct snd_rawmidi_substream *substream;
> +	unsigned char *kbuf;
>
>  	rfile = file->private_data;
>  	substream = rfile->output;
> @@ -1681,8 +1655,15 @@ static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
>  				return result > 0 ? result : -EIO;
>  			}
>  		}
> +		count1 = min(count, runtime->avail);
>  		spin_unlock_irq(&substream->lock);
> -		count1 = snd_rawmidi_kernel_write1(substream, buf, NULL, count);
> +
> +		/* data in runtime->buffer can be sent at any time */
> +		kbuf = vmemdup_user(buf, count1);
> +		if (IS_ERR(kbuf))
> +			return result > 0 ? result : PTR_ERR(kbuf);
> +		count1 = snd_rawmidi_kernel_write(substream, kbuf, count1);
> +		kvfree(kbuf);
>  		if (count1 < 0)
>  			return result > 0 ? result : count1;
>  		result += count1;
>
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> --
> 2.98.0
