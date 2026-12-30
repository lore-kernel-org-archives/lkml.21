Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633431;
	b=Tk9xIgrnH04fj9Fm0C5Zg0NW0r9mtdPb2rPx/bopnW6Y7iRSWm3woFzHf42zDxJg16n0
	 YQoLBSSQmxZbr/SJW36L3/2qoAQwcpBJjztVXWDBADtlPa6ocxcrGSyMvOmpXYjIL4GIk
	 Yz4MTq2a/ElgYNEozyk0hI3t/LhdIyTo1eCqI2EUsAVKfnZjyxIdHqismFTHNl/M3vJDS
	 lb+BP//A3q/zMqVLg4NbFrWmC3Ubmelo7Jvr/qorekdgjH8RVO4XuIR9KuzuZdN/XvHE3
	 116NeR1WJQd7sfleW1eQcB+TG0J/8G+wyoX27rxPmw1GGdlRC6Yqz3+kEryUiyOq0Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:In-Reply-To:References:Subject:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=k4wcW52NG2MIlNii+E3EkQPXEsNbG1sWv8UJ6z1wnu8=;
	b=vesoDHwTTJbPnm7j8HpAZ0AwSC5Vf5QnHhvVQCO6fV31QAiF7xHylwBOTqI0ZQ3bDhbY
	 n9pMe/MDdCIr789YIIIOXWQlxh3KLWX6ik2OR5MQHwpMY3ayDXuI5F2SSGD05TpFUJHez
	 6a8FQPrxdfjs6RqlHRBbbG6w5eOAze/Qfb+Ygl7C/wpDF2X2W2Qxeft8Xwl0vSJ0DYc3c
	 62IEhHLOd2eYw8cOl65vdZhORBZPS+FjBb5dWSNOfWfqyG1w9NpsSz69b6h2pDriM5oX+
	 Ws3b+rYezb3qHpzdPPgIK1nF6T/qIOfISBi0A7pf7/BoGSVaT+WQ/jNSE1uwn/E8hTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJO3tI5Y;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3B4606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE3B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJO3tI5Y
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso14175867c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798633430; x=1799238230; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:subject:references:in-reply-to:message-id:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4wcW52NG2MIlNii+E3EkQPXEsNbG1sWv8UJ6z1wnu8=;
        b=bJO3tI5YCqlkInykC+kVvrWXggNpTPXZaIQFdHRQJThFLCMTqSAJhY7thHm9yoKMhD
         aHHwD7aafn30mrCWytx0JJM7SUvPJyhqsE6nWNttkQl0DWkJXaSImUP2df4Xr/snaiTS
         GOmK1onW59Yfd0yIq/R4j1ei2Q/WGokrvaR8eHVgfBKH4v1Kp0rQ/tdkJSgMI32RIK28
         fF/GhLPI7jtYhNaTblJLLvuRF3eKhVkz6S5dKXnw9e+OgKBrtNXeAWodcLvUPb2Wd4yC
         hgu99yZRbOVoA35XaMebiXlJwGqYfzV3Ty6uZyNmiQdn5yRSYBHNxVCdr0XVncHd1jJp
         2Xvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633430; x=1799238230;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:subject:references:in-reply-to:message-id:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k4wcW52NG2MIlNii+E3EkQPXEsNbG1sWv8UJ6z1wnu8=;
        b=i435oF2s/znS1YSQ1fMkokbUSazPJF16/u/7qPoghX11O/Eyq5Hl2DZUFC9xSsqAZ0
         vvDyR3iRrRO5caFo+hYZlo/SQKCmi8crzsawD2fOVloVwQ8njrAxLDzFYW2yqIp9ECiI
         XSQQgi6fNBJ5hSOOEe2uyNmJU3i57Xq4xVrM0AtVLnwIFagZcniFO1PwawF9PvrrgTJj
         Hw0IA9Kc1FzLeytYcbojId0/93fUeqkn9o5FjBrdkLo4LY1KwU9FcWwTBNsdkTtS3qkE
         hgCS3uUKTFCLToRCuZ3TjYSSFFkL3RVWa1RyscDQOohtft/hHiMk6TAPMWipDL0rfhoV
         dNWA==
X-Forwarded-Encrypted: i=1; AL+hErF0ERGyGwdd6JNsoGf3nYdxnBWzdoj19Ujy6kxLY83qR0L4KjhKuUzzTKFzPLsgKQhG8mwy0WjSgUpcKXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbosrEny5iW0bgMTBQT0Flk6TuQfWIt5Dv1QoySI+zdYvZBOVO
	clbBfh0f3omP2iN9plbZanN+zQcmi38zMh4HQ+KXsSU5U27eouJ/+YzO
X-Gm-Gg: AZFdTZfRdmTF6C4tVV337Cep6KPVk0M4JzZ3rcw0clAET0tKPOS8RR4+in6smxRHZlF
	OUR0IO+jiUjE+Cl3dHTg6xsBagOIybLU3wHHW9k2faWn9ReLnEhzeWExIzxpyZ0px+ciZ1Mzl67
	MAf9zN9P8IF1xUThjg0vN2atrSWeV8NRy/vihhC5zzvy4ujq3uQuVH1Zp1Cw0lLtou3v6L48RUe
	r9eeDcB1o4uqzaDILpRJ75bW+h0Luqcecx3qR43XpERQ/Y9GyKyA/eHDgXWTyDV/wl9NFVYBeEQ
	N2DMSpnJiU1cI66259IBtZ3JWgAYVdRRbINXHqmtnirklRfY+q1FT3Hl3ISJanVVumoqqx8NpeB
	7s8jqeVYCLYU4O+KabjiflV0jKv7WjoUUURUgFGVikwPY6mVYPFqt7gv1A/qAB43ZnvasyFRYNX
	6KwOZoBTBUtU6DH35jq4qhMopVNt79lGwY+/YodF75jf4cEy6QhOMRARJYKCUYe/hFxNLqWI95+
	lCiRyNqgOheD+dJqFyiEJjPxhhDCnO7DZi5Y02SAvNBBQ8IpZGBj/5vHj7x7vv/dGNt+/MZRMb9
	Qatb5Pkg8P9G5/J5M+5B+8CnlZu9hXDvk18UEBTuLGdT6CSpfwf6Ncs9H64CkfIMsC2INMxrv1J
	qC52VoyNOdJpXQZj5F59GfVFAlXozptbPva0FAVw4kJaKL0PJgzhoyBr2oQL1RmPCLGQjHvKkP9
	ojpoEEiL6R5hOC6yNsYA==
X-Received: by 2002:a05:701a:814c:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1c9b7db2415mr25306673c88.24.1798633429874;
        Wed, 30 Dec 2026 04:23:49 -0800 (PST)
Received: from ?IPv6:2800:a4:a84:5900:acb0:2334:3afa:3647? ([2800:a4:a84:5900:acb0:2334:3afa:3647])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm95898787c88.15.2026.12.30.04.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:23:49 -0800 (PST)
Date: Wed, 30 Dec 2026 09:23:46 -0300
From: David Diaz Fernandez <davidiazfz@gmail.com>
To: Kailang <kailang@realtek.com>
Cc: "=?utf-8?Q?tiwai=40suse.com?=" <tiwai@suse.com>, 
 "=?utf-8?Q?perex=40perex.cz?=" <perex@perex.cz>, 
 "=?utf-8?Q?linux-sound=40vger.kernel.org?="
 <linux-sound@vger.kernel.org>, 
 "=?utf-8?Q?linux-kernel=40vger.kernel.org?="
 <linux-kernel@vger.kernel.org>
Message-ID: <00FB905D-8807-4C87-B716-00B9B5C52B8B@getmailspring.com>
In-Reply-To: <55f38b7e25fa44d593ffae542d8c9c80@realtek.com>
References: <55f38b7e25fa44d593ffae542d8c9c80@realtek.com>
Subject: Re: [BUG] ALSA: hda/realtek: No speaker output on HP Pavilion
 x360 14m-dh1xxx (ALC295, codec SSID 103c:866e)
X-Mailer: Mailspring
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Kailang, the patch works.

I built snd-hda-codec-alc269 with it on 7.4.0-6-cachyos and loaded it
without my patch= workaround. I set COEF 0x0d back to 0xa02f before
loading it.

  COEF 0x0d before loading: 0xa02f
  COEF 0x0d after loading:  0xa023

  Speakers:              work
  Headphones:            work, no whine
  After suspend/resume:  speakers and headphones work

Tested-by: David Diaz Fernandez <davidiazfz@gmail.com>

Thanks,
David

On Dec 30 2026, at 4:04 am, Kailang <kailang@realtek.com> wrote:

> Here u r.
> 
> -----Original Message-----
> From: David Diaz Fernandez <davidiazfz@gmail.com> 
> Sent: Tuesday, December 29, 2026 9:45 PM
> To: Kailang <kailang@realtek.com>
> Cc: tiwai@suse.com; perex@perex.cz; linux-sound@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: Re: [BUG] ALSA: hda/realtek: No speaker output on HP Pavilion
> x360 14m-dh1xxx (ALC295, codec SSID 103c:866e)
> 
> 
> External mail : This email originated from outside the organization.
> Do not reply, click links, or open attachments unless you recognize
> the sender and know the content is safe.
> 
> 
> 
> Hi Kailang,
> 
> Thank you. 0x0d = 0xa023 works on this machine.
> 
> I tested it with COEF 0x07 left at its original value (0x0200):
> 
>  COEF 0x0d   Speakers
>  0xa02f      silent     (original value)
>  0xa023      work
> 
> The speakers also work after reloading snd_hda_intel with your verb in
> the patch file. The headphones work and are clean, with no whine.
> 
> I can test a kernel patch for codec SSID 103c:866e.
> 
> Thanks,
> David
> 
> On Dec 29 2026, at 4:02 am, Kailang <kailang@realtek.com> wrote:
> 
>> Hi David,
>> 
>> Could you test again with below verb?
>> 
>> [verb]
>>  0x20 0x500 0x0d
>>  0x20 0x400 0xa023
>> 
>> 0x0d : 0x3000  this value was wrong.
>> 
>> BR,
>> Kailang
> 
