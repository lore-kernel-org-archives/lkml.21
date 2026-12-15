Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342723;
	b=DhdALfpTeBD6XK+KSQuA7ApMUt/Qy0cePZb4l2jrRmEgIUwpcGwIJF5dvBL0rcnLZrf7
	 av9KxW+8108yA0wn8J5CM8UA48kmquyYLEABWw96nRVC/ww39HetGXe40NpmpBd4wMA4k
	 beysxTa7ipcSEQmGoXP/6bz7uGyYL2t6h9zKhZEtxP3LXUEnvNfa+gK9vxJfObByJRY7r
	 1Bu9tKyyTY2+h+i6k6VexZf6NVbsxj11+Vt1pVjLzrHkGj48qiPgsuMUY3EXvxpXkzkME
	 8W6Dc5bTEDlsgiEXhk05yNDgx046FC+VfPMAEEd9Wfs3sBt+1EuyvIVBjxYJmkngEHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0egsV8WH1reC8m6S5kRf9/cRP815h3M1/KSwR/OQ518=;
	b=bDVGKqN300dDlarrRyhPAKFtKIuwijO6G7t852ZeLsqY1APaZiS9jxucC9MezmG6hcyK
	 QKbk83Ito+ZUDdgEdq0YaEotib0VyQwwpQxAUAGZwiHlDe9PdqSRdldy/x0vodaKlsie5
	 OQFizwMPrjwH+nPyR0NGZuNypQqm0pGvNzST2pvO/UGYRe//YcmGCEoHXu1+Q3US4aqfi
	 9guE+b7JqO04JXeYoN/88jRJFUnx2GeeJ7Pc/FZSbjlKjhM+pGNCosNYdmtTrGVpzbGP4
	 cES7I+wHpG27Qsoo3kjx+pQRthV8taC2781Vt/jZdK1q4Yd9KzqcHIdMH5a94ECOHMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RQFOlIEf;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C82D606A337
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C82D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RQFOlIEf
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so513232f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797342721; x=1797947521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0egsV8WH1reC8m6S5kRf9/cRP815h3M1/KSwR/OQ518=;
        b=RQFOlIEf73PkqrNuPfiz9diEAmzrVf79PrfEr1BXIUo6nXoji6NVyJyE0jXtnr+jTK
         H/9vSv9oFRccuhox1ZJpQ39nYWrMsiCRc+bRgHwqdcwwBumJ9+3ifO3OWmQTt77hYVpc
         SS4bTM3BrCRFOf4jNlSnNqv3D0yYqc9pb+b/ossGZcnEsTbRM+TlS+/uPXYXaTY57QAW
         FqLbBetTWkcpftGpfxtLUkTJfakqlUtHvTtaMyb/xy0Z76jP0Z73w+9i8DljyW6nK3EJ
         W2sb2Nl3SmAhVNV9AaCo7e8TURQ7nOYE++QC/zKRi5orlDPDAqsvu/HExNrspsDbqC4r
         5I3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342721; x=1797947521;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0egsV8WH1reC8m6S5kRf9/cRP815h3M1/KSwR/OQ518=;
        b=PByd/bYdjTw5M8bKgnrmsSL89hyFfr4AVxx8jqpskP9f3BT1yRB5XdnyJ07G20zoYh
         RpnH6XaJrWamG25lhlAPAgxSXErjfCT3NMnR4p77l/AadjtUxHrrnoMNI7khxDrKX/Rx
         7rDDK0Fa5NDp/3FKh8lzX2xsl30OaCrhUirFxtAtK+gqPJbmS5Alxim5soZwMQmbH4ew
         8ELqQyQ/qApUQKLG79qwoTqku2THD8nPIagTGZJzy6SLHgUe5lyWBZTdQJsd+wJ2hIyJ
         MEIH68vrPKnaeZgldrdACXLBhuM/J13jyr9369Hu5FPIiUeXYy94knV1TfJXOfTbDGjF
         CNsg==
X-Forwarded-Encrypted: i=1; AL+hErE1kUK/Nu6NkWQ0jdIOu2jjzj2vOyetOQVU+90wT0KS/Chr7r9UW+lBrwAN+DuGrijzueLPpm9mTDo9S3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7tZgb9kRpTATzDb6jf/JaUmYAmoHLH0dohwmAasQQHIuC3TYm
	/Xyv7prBUxGD4Qxu23hDvv4rgZssVAHmdMt+sOSd5gSZA92DQ6UML4ZDV022cbdWRyU=
X-Gm-Gg: AZFdTZcm2uHIZBfrMFsb1DJrBCB3FU+giBPrA2zvvavysZ+lIRWfprSUWY6hpR/LyMG
	BMz0Ijebs+Nji/B+YSZdMM0V2tRgPovTMniAPTd4tLlFQyi3MmqjV3Ie7cXvqF4wdT3XUtqyQFo
	Phg9J5gXbJuykpAKWekjA2MYR5s9rKoXtpCVtArmXdI8do9zSEheAu/XG71lG2csXAeKfLuTFTr
	VpBP0G3ul2IDLyBKcL/Y1q0giLwS3plPGfXnb2h89v/ZqFZ6xVcbIJUORhkpEv4VobnorlK7hz6
	47sZg6sPWyxQR5sjvzGQ+C+dxeAtWnzmcwh5PObLkM7iTI9PCfKxPVl5th/ZtcmHGSf1Ovgz5+u
	BbWwQbeXZHyFxCk31x4mrQBi/+pVMheAwOatLUVmXRdV0X/a/4/GgpbMqb+wHf4RKHrgqCVlFlJ
	hL08hAfnxypBnpDr4yZ32TiDGC0f+/OGwMLoT/WW7vmA7p9mRwb48MemeP71M5Q0Q5B80AotWCB
	dY/XyUbUXAFDXC4csDC+1VL6lniCoXrvF59NrGPP2CJ7ZP891U411TCEsuwsF5mQmCGfH9DYSGc
	5Jp0AWmsMaojvPsqzABt2NJsyTqrbgTlUx97tHJjrxESLK2Z1nHkso0JvNofQjc2IWpGaw==
X-Received: by 2002:a05:6000:4383:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4e924e3f1bdmr4759529f8f.43.1797342721063;
        Tue, 15 Dec 2026 05:52:01 -0800 (PST)
Received: from ?IPV6:2001:a61:13e1:c401:a828:8c66:1cc:dd18? ([2001:a61:13e1:c401:a828:8c66:1cc:dd18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc6f7bsm3514002f8f.39.2026.12.15.05.52.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:52:00 -0800 (PST)
Message-ID: <181fb8cf-25bb-450b-90fb-5ed797b24c5d@suse.com>
Date: Tue, 15 Dec 2026 14:52:00 +0100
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
Subject: Re: [PATCH v2] usb: cdc-wdm: fix double submission of URB
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Timo Joannin <timo.joannin@gmail.com>, =?UTF-8?Q?Bj=C3=B8rn_Mork?=
 <bjorn@mork.no>, Greg Suarez <gpsuarez2512@gmail.com>,
 Gui-Dong Han <hanguidong02@gmail.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
References: <20261203121557.249197-1-timo.joannin@gmail.com>
 <adee423b-adf8-40e0-8eb4-aa09eaf79a39@suse.com>
 <2026121152-lullaby-barometer-610f@gregkh>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <2026121152-lullaby-barometer-610f@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11.12.26 16:00, Greg Kroah-Hartman wrote:
> On Mon, Dec 07, 2026 at 12:46:29PM +0100, Oliver Neukum wrote:
>>
>>
>> On 03.12.26 13:15, Timo Joannin wrote:
>>> Syzbot found a bug where "URB submitted while active".
>>> This is because service_outstanding_interrupt() doesn't check whether
>>> WDM_RESPONDING is already set and allows it to resubmit an already
>>> active URB triggering the warning.
>>>
>>> An earlier attempt to check responding in service_outstanding_interrupt()
>>> was reverted in commit 1607830dadee
>>> ("Revert "usb: cdc-wdm: close race between read and workqueue""),
>>> because wdm_int_callback() left WDM_RESPONDING stuck at 1
>>> and service_outstanding_interrupt() decremented desc->resp_count
>>> before checking the bit
>>>
>>> In wdm_int_callback check the desc->resp_count before setting
>>> the WDM_RESPONDING bit so that when desc->resp_count >= 1,
>>> we leave WDM_RESPONDING unchanged.
>>> In service_outstanding_interrupt() bail if WDM_RESPONDING is set
>>> before decrementing desc->resp_count.
>>>
>>> Reported-by: syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
>>> Closes: https://syzkaller.appspot.com/bug?extid=eb8f169da355a394fe04
>>> Fixes: 73e06865ead1 ("USB: cdc-wdm: support back-to-back USB_CDC_NOTIFY_RESPONSE_AVAILABLE notifications")
>>> Signed-off-by: Timo Joannin <timo.joannin@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
> 
> Oliver, this means your ack will never be picked up by our tools, so be
> careful...

Sorry,

I am not sure what happened here.

	Regards
		Oliver


