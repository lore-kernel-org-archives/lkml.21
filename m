Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629907;
	b=jgVALV3Yxv1C9avVf7CKWXdZDhOOogHn0LUDCEiP6Z9QY7R255fIsI5caJPTu6TO3EAe
	 VVIdAqP3nEaX8X+hHX8TtZx783gt4L5MaQ7tSGAAZNX0pz/ZE/go5FnAJlw63C3VQg/DV
	 FJ4a48+GLXmDB8MUjwowkMrKzt575a+WRSjYtC4CXGhD8BHd+F431rv3u27sDupJ9/ObX
	 rwhb22EacZhsehJaCf4Q4G3FElekrIOL1V/IgZ9G2H4/CI54uSBH4Ehw2Gpwd9ThyAjnX
	 NXVqONtN2/pyNWYNryjYq9iI1CIOhueUJb+k7avmuUWGIyW/cToGes1D77Og8kcylJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QjpFUKbLjuF+cUTkP8WJvOoRaL4iKcnhNK8rUMGU/NY=;
	b=Pz0hQWVkMyDsIJqlwiQ0wXxGiBTXfpojpzjSg46Yko5+kgzvkXprS7pepKyoFIZsG/vS
	 v9QoIyNUjx2FQkqA7eQt3jnO3dbk+xrfDLPzMoh5FAqqo3fQNwk6mujJr8vaelimLmAU2
	 DDKOJv6JxNsM/NtI9Cfo87D3n4wW36ojdNidlRLNk4JLzJqCSQA60xT108/3zXckIEuOg
	 IFtcWY516Ga6HL3mRD7hrFhd2CIH2MsP4NTsuXlzBVZYOcM2ucWTxEO+rIe28+F9LTbIy
	 ehBhXUviVKvRVVw11/CCY4WZ7qtyNDwe/bVgeYBrGJ8h+V4nxnV1A94QxJ3cv2KWl5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOvsWRxd;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD338606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD338606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOvsWRxd
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so558540e87.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629905; x=1797234705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QjpFUKbLjuF+cUTkP8WJvOoRaL4iKcnhNK8rUMGU/NY=;
        b=nOvsWRxdXQyNeXtwnuRayw7DEMhxQ+yPS0OHybrDsvGBcuyGcQarPFuSvndS9kWeR4
         xg6e9q7a+f1vY3U7/AP6fK9sskMfwajMlCiLRAQ/q0YZGczVvBd69E4aW47zL1sIrhTV
         xnmmyAVZRo25rfeZrDkh2OAGmO16wWZMxhyFR4Wigv0+2NAfZ5jJyu+EPAHIVSgQ4pBe
         afeW92icQvvH1g6AYvEUMzW8nBjLn37NQs5Zue8gegW9ll4bcPiGo3FHKTIc07jIt4ew
         uhbdj1itjadJ+vNuA8s0UX5qw5+my/WE/dqfFhZeYFQJVd6dINr1QTQShb4TcA8nzGcL
         aq1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629905; x=1797234705;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjpFUKbLjuF+cUTkP8WJvOoRaL4iKcnhNK8rUMGU/NY=;
        b=pnrmCpncSMdTpa2af15LJ8PWWsocqurElWfPcHBDixOJQFLOxzYCu6w/z9G4l2zOJH
         uMue0dmWfvQ8Dgxuxjhf9mS1SGeXCemSp+QBuTsI1B03JaNDkAtXHHkA7bkxZiciUfOy
         cHi9mV1N0Be0fxO7A4D408hStVtxiaebYa9b2EqV1+ANc8x4PEhl9eAYzYN4DM3Bxbby
         JlXOjD57Q7cTm1YVB/KycsyaFcFeSTRY67NE/9gwVJt/tdZQG7npMTHhZ2KUIKs9Za0i
         qPLmeJ9vyb2zMHQuO4wHjXlkmos9sJH/xMhcOZj2iOBShT81NT+pnGLfR/TNUbj9dSwj
         cyWg==
X-Forwarded-Encrypted: i=1; AL+hErFrlqPpfzU57yBcu1MQPwbfL3y/RRkBMs8WsvPhz4jlKiIk5l9O18+5oztXvGv3kuV81S1z8YrjrbcxzCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa3HIczoyYTDpiBwJ5+AcqIA5D+65n2PP+xGc5sy2fJ0F+Ja+I
	f76jcbWEtSg1/lLsZ8cKxh0+ZVtYU2Dk5PSEoG+40pqv5DeWl64fu2Ryr1oSFw==
X-Gm-Gg: AZFdTZfD98sUXL5HoZTiNpVpj0fVsBL+P2CYlCx21HFWQoCP9R7zX2ckEyCah75iEfh
	EfTWZSNf7ZAF42lpdCFYeQDINf22+1e8NPosAQjXRPUVKb4f8N/u8faHy1uGF9HYFzK18KUSNoz
	IPUjfJ94tJLyXfjXwfM2ytfuC1OEnkFHt6ytkrE5icUXGmJfhnKOBx3pQufHoM+YcaxHs0bSwzX
	Pud+4/4z7L5dnBuEh0KeYAG7MnjVIG9hEBS1wfNviFMIqi0RPweK/8vqekMLAKVHQJatWGkOCdO
	/ZEQw29QVopth6w5zooMGybkQF5bU2jGM4dc7CQl9tPiqv98lPrkL75OfR50Hm5MUvmzSvibtLt
	xs/C0jgJH8BnjILRzuHjGuc+7/ZGxgY6/2BKgPh0nez3FYXcV0XtdwS6N7Tmyn9nXoXu7zxHxPa
	ib/0Ig4xzELo4YizhXSJ5Cv0+G25hqbYS/eijKeNdWkfj3Q/8sfnqpEGOr44lZx4L/Z1X29K/Kb
	3UvlD05quAnIrsy7xQrpZKRNkHKZBQkcVIefsiun4NvDM1b0G8bWwtphDG8+Z/Ji5JRmkg5JSJP
	k/2QpTe/zeaq3rIfNKAqJGj8kloOLIBc0Mi9tvM/FuDJKYqDKLVYBSE6gqOmug==
X-Received: by 2002:a05:6512:619:b0:5c3:98ac:32a9 with SMTP id 2adb3069b0e04-5c398ac33bbmr664903e87.0.1796629904616;
        Sun, 06 Dec 2026 23:51:44 -0800 (PST)
Received: from [192.168.1.89] (c-85-228-45-68.bbcust.telenor.se. [85.228.45.68])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39bbad3c3sm835562e87.44.2026.12.06.23.51.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:51:44 -0800 (PST)
Message-ID: <2e45a99a-7b46-c1f7-faa7-010f7229ecaf@outbound.gmail.com>
Date: Mon, 7 Dec 2026 08:51:42 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.10.0
Subject: Re: [PATCH] char: xillybus: use stream_open for stream semantics
Content-Language: en-US
To: mdshahid03@gmail.com
Cc: arnd@arndb.de, gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org
References: <20261031083610.87160-1-mdshahid03@gmail.com>
 <24af6daf-dbf3-5c47-beb7-077c4473ea7e@outbound.gmail.com>
 <179433267498.153154.14194819686748523311.b4-reply@b4>
 <179656779006.234358.14956830809236836492.b4-reply@b4>
From: Eli Billauer <eli.billauer@gmail.com>
In-Reply-To: <179656779006.234358.14956830809236836492.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Shahid,

Now as before, I don't really know what to say, and frankly speaking, I 
don't think my opinion matters so much. This is a kernel-cleanup kind of 
issue, so Greg will decide on this patch too.

Regards,
    Eli

On 06/12/2026 15:36, mdshahid03@gmail.com wrote:
> Hi Eli,
> 
> Hope you are doing well.
> 
> I also have a similar patch in the USB subsystem, which has been picked up by Greg KH:
> https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git/commit/?h=usb-next&id=8e4f387616d40f0bde7b9c80e76fcc536f02a240
> 
> Do you think also this patch is suitable for merging as well?
> 
> Thanks
> Shahid.
> 
> On 2026-11-10 23:14 +0530, mdshahid03@gmail.com wrote:
>> Hi Eli,
>>
>> Thanks for the detailed explanation and testing in HW.
>>
>> I think, if this doesn not break anything and using stream_open()
>> for these channels more logical ,then ,it make sense to use it.
>>
>> Thanks
>> Shahid.
>>
>> On 2026-11-02 12:23 +0100, Eli Billauer wrote:
>>> Hello Mohammad,
>>>
>>> On 31/10/2026 9:36, mdshahid03@gmail.com wrote:
>>>> Use stream_open() to mark these channels as streams and
>>>> disable unnecessary file position handling,
>>>
>>> The difference between stream_open() and nonseekable_open() is that the
>>> former sets FMODE_STREAM and clears FMODE_ATOMIC_POS. I made a quick
>>> test run, and FMODE_ATOMIC_POS isn't set in either case. As
>>> FMODE_ATOMIC_POS is clear, no lock is taken while updating fpos either way.
>>>
>>> So in effect, the only difference is that FMODE_STREAM is set. Frankly
>>> speaking, I'm not sure in what way this matters, if at all.
>>>
>>>> allowing read
>>>> and write operations to run concurrently.
>>>
>>> I checked that with hardware. There's no problem running read() and
>>> write() concurrently even before this patch. And I don't see why there
>>> would be a problem.
>>>
>>> It seems like FMODE_STREAM was supposed to replace FMODE_ATOMIC_POS
>>> somewhere back in 2019 with Linus' commit 0be0ee71816b ("vfs: properly
>>> and reliably lock f_pos in fdget_pos()"). That is where he urged the
>>> move towards stream_open(). But then he reverted it with commit
>>> 2be7d348fe92 soon afterwards.
>>>
>>> All in all, I don't know what to say about this. Calling stream_open()
>>> does sound more correct, and nothing broke with this patch. But I'm
>>> generally unhappy fiddling with code unless it fixes something.
>>>
>>> Regards,
>>>      Eli
>>>
>>>
>>
>>
>>
>>

