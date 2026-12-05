Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476138;
	b=lUnDd8+ubVE4qwifluXEQrYnfFp6z/Lxgw1zNZJBi23HTfWs4aer0wMZO0NxjGtmDev+
	 sBQLlzwaM4RkecwC0Swun+QFlD5D+2iarCYqGAPd/IQn8q5miIkt0Wba4PdnbKnMEyiBl
	 063ENxnMcI0q8kt0pjlPrLiSdICcwIt0NBIgRWEyVMWtnyaMS9D3AZvrvtNo9rZnIBUcS
	 o9dfZxXWmf2fyoLnec3kjmHHBWPANsPZiSdXq2o3ob9+zmdGjB7QTjSoqhHPCUoOl+SCe
	 LhPkQXbdRCFr/a4aqgp5Sg1fd2x26l1nItRi+EWNPF9xLNulQ55M1jsh+gkl49ifSLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=PSnEo61asGC0gw2RIFOL/sN8eHMFAsql5xdxI429F7w=;
	b=mDzveUDQKErwkOtV8Oc7WCYurDW0Ws9nffBpiMNM0FV1cNq+9UmRMnlx9u7TVa0pQngn
	 kNoIm2omgqejAsjqO3W0UwaFMrCD1Fhu3vm+mzcwLL09hvu2o441Hulh4En5G7PIOcZSf
	 fx9/SeJed8KwOfDedYL9NBATANuOhAJFfPlIuH6Iq46LXmK0sTy7aYyv9SaMeMTpW8KT2
	 wgRofqIQ2DH5bE0j+Ps2IbfiDSLRVgjAOdhN0mj/BwSDBCbO99WGTo0vtZCVvgf4qWpbg
	 gwGzXrDauMmW56gNGgkQtyR2+NKjvdH+d3QSXA8LkRq+IHj0+M1U1Xp2pkNXEQg5i7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygDFM1RR;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56809606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56809606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygDFM1RR
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so924796f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476137; x=1797080937; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PSnEo61asGC0gw2RIFOL/sN8eHMFAsql5xdxI429F7w=;
        b=ygDFM1RRZ/Cq83h1u78pNr1XDuOn8vHS3ogCyg5a92cqu86xNnVPfDH3v+QwSGScNV
         MpwFD5qX7j48F76Qj+RX/WGTLljpgbxz6n5LmnnFDFvQoxjcHkSVfCEQ756MG6jfraDb
         xNIUJEL6zs4EHEY1pVMjCLQkL90Grgac7L3Vb6e3SlfbbvLlGdXpnj+7K3RZ3UWeZJbY
         t4JjFvX2wRRBAFtQlgedMVBpe5kZsvVsCtmjB8gWbaR3VA30vh0riLLllCFU0kyf5ynH
         WsyFWb4vpQ34sm/iZGub7KajEYLGdvBzspRdMe4pprFXWnMzITJCzS/rRSgjFhJRH2q9
         GdRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476137; x=1797080937;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PSnEo61asGC0gw2RIFOL/sN8eHMFAsql5xdxI429F7w=;
        b=vnqZDNv2t6cMQUhk+AnlzHv8C+SfSfPByFkhyaS+szWEs7o2swWFLWWeuBFXpdlesq
         kI0Lwlty1G7ReOiwCbIYB1FS8jAtYACJfCkXqcDG2R5i1q7XBtbeXuWLcAiUkwJ1WsFv
         blwbubALm7VdDmVFt5xsg/AOZ6KrhwahVz88nLBtn22HUB/EkyPugMXR/U+l448jLvB8
         o6j+tpoC3LGL0vgGgwZzTtPaxZxbmzVbqdvXg/sq64M88QOwl4m9aGLxdmaEteysQG7j
         cSk+b2don/oPyMvCS+giZOkJcVbO8vHxVs+0zpxNqtme9oCb9dFR2arO9i19xVAtferE
         U/yQ==
X-Forwarded-Encrypted: i=1; AL+hErHKwbNSiF0XskONr7AheTtVXSlgfcXlAU/g0HArl65ubmGjL6XmT/fOpCpdRSLSb8T+pDU8dVcexgvq7Ug=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfYjTuKjw2ZOmrJ1zodUoEmIo7fUobTT+3K03xg1iM+x3cX3Hu
	Vxthc14RBTzZG88t+tlFGOkcS60d9eTrZRYCTGeq98IvEOCS6E37m651
X-Gm-Gg: AZFdTZcJ7dx8N/XJr2Q3P0g31c/Y7DCqIq7v5HqQLVRHlxgnSuRMtw7DjdVuI9XRNSX
	dlbC0tZO2yabD8ZiSRXzmSVm5lmSH5eBStWhlBjrQSk0ZOhFYbQNIvUdMFzWZjZaz2N7cPxL4yp
	9hPW/QF/51yMh8kHe0DgFdJWpmdDlF4KL4HJ6C3m+elE6aKBVYX8exvoRQbzD9slQHUzslHqGGZ
	sf7F6z/ITaF8rUjXxCSNSbQ4NHw1ibODtC34orYP0hGZno74VaD+QgGtrNpi25s2TqNoNBYKMtZ
	1TDFhxWXr7OOLvAPCca3i1ioC0L8r4iJ0iS86Oj7yX7BSH9YmVg2MSIqzNpo2QXwr/apjoDz5nw
	67VMlEDxbwaXLMzu4XtOLHA1P4Rh1MHkcBE4wKd18aGsnYYxySyQgwsbhbdJ5UP7P/4VRW5seb+
	QRA852OzzQ+lqoQwwKAmqin0d43apHE4mUA2w2vnKp999Htxo/rvQwh7GtsmD83HPlZlzPfy6Ji
	0Ly5IPL0969j9PLQ6/4lsANWrk7gc4qPh8d735FsaTWodLkK/VO2m5tQ2RGU97LzM4SwUuAHU+B
	vwKAzD/AZCwUJOpjAGYVtKb4eORnG6N7NEM=
X-Received: by 2002:a05:6000:24c9:b0:4bf:2f54:8389 with SMTP id ffacd0b85a97d-4d1e8dbcdf6mr11956927f8f.9.1796476136598;
        Sat, 05 Dec 2026 05:08:56 -0800 (PST)
Received: from smtpclient.apple ([45.128.223.51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d87sm10627355f8f.40.2026.12.05.05.08.51
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 05 Dec 2026 05:08:56 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v5 2/2] net/sched: cbs: use atomic64_t for idleslope
 and sendslope
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <axPz7kAf0hEBQa-v@ashevche-desk.local>
Date: Sat, 5 Dec 2026 21:08:39 +0800
Cc: vinicius.gomes@intel.com,
 jhs@mojatatu.com,
 xiyou.wangcong@gmail.com,
 jiri@resnulli.us,
 davem@davemloft.net,
 edumazet@google.com,
 kuba@kernel.org,
 pabeni@redhat.com,
 horms@kernel.org,
 victor@mojatatu.com,
 mhm.dawod@gmail.com,
 esalomatkina@ispras.ru,
 netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <B815AF4F-9212-46D2-914C-E5A3392EA7AF@gmail.com>
References: <20261205073304.86227-1-163wangjack@gmail.com>
 <20261205073304.86227-3-163wangjack@gmail.com>
 <axPz7kAf0hEBQa-v@ashevche-desk.local>
To: andriy.shevchenko@linux.intel.com
X-Mailer: Apple Mail (2.3864.600.51.1.1)


On Sat, 5 Dec 2026 13:22:22 +0200, Andy Shevchenko wrote:

> So, what's wrong with combining these two now?
> 
> 		credits = q->credits + timediff_to_credits(now - q->last, idleslope);
> 
> ...

Agree with that. 

> 
>> -	credits = credits_from_len(len, q->sendslope,
>> +	credits = credits_from_len(len, atomic64_read(&q->sendslope),
>> 				   atomic64_read(&q->port_rate));
> 
> And how does this help? Any value read by atomic APIs immediately becomes
> outdated (yes, by luck if not synchronised, it may keep the same value
> for a while).

This change is not meant for synchronization. The intent is to
prevent 64-bit load/store tearing on 32-bit architectures during
concurrent updates from cbs_change().

Thanks,
JW
