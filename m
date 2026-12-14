Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265966;
	b=s1BAiP81eSLV6zK63Xzq16fIwxCz2mAK0T2kgntNS/36CUzh82ZDX+47Fe3DI1yiGAeS
	 QW2gfFBGaPY8d/WHDSjP3Srflf6l3vAmwPhz35deuy6HnkypmIlno6u2MezZZjJxrGxuu
	 O+qAWiz2+/uWg5ukTamHQA2laobVhseXh39++YhM3uDhb94chaGNabQrUGzrPDsS1DhXp
	 QeKDZnf4SqwOV9BpdOUz+CbtkRn2BCDlJkUVZMw9tN5HiPRDjbMjY1+/tU184v170pyvH
	 i7zbMGzjlQZRvRxvFuKgv/M/Oxu7+zobP0l6qSsGRGjiztl8W+P8KF1P50kr7/Gx79w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NYaJe6yF9AqsB1g4s8e/uvYvzGeKFMzcQp8OHVpg6yI=;
	b=cF4lWpIuLybw4IRttXg8ExOc/gNZWlIQvg/oEu9lWHpmnA4zS2p6QGj2c4d3bcrE+PWo
	 kZ0LCNMg4wCjaDJAPdm9xwXjpBs6ohIAqerhBFzDS1pWWCoHWIPEmJtdRB+LJovqaYWOq
	 dRjj+ZlftbPA+vXzWHDD3yGFGcrk+9nppRNtiRUnqXic0K2kqjjeziWz3Sg1v11h/VWZ9
	 dTrX2DTmDN4b8oosv6w5XHk+rTnyCfBqTvrUWB1x1RLoxf/4tawH1WrAL+1JkrF1sGMOn
	 lId/0KjIdNy157+qTZHVD1iNOLpc7wlGTY0pL/BWUaJok9yZxeKkU68vbGF0XWRijCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAQ76mwR;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F766606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F766606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAQ76mwR
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-536c8f958d7so23610001cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265965; x=1797870765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYaJe6yF9AqsB1g4s8e/uvYvzGeKFMzcQp8OHVpg6yI=;
        b=aAQ76mwRPnQ77+Hu4jm7MKfuk9zzksZY48vZR0m/kLPjmarFZ3wKkFDK2/ReGYtL2r
         2j9WfDI+K1YG6hsSJa9dxt8XmP+9mBB6lIFZtmgw8KhQk2gYXxEFZ12RmkDt/4y3r+Fu
         VDYK5plBrokvFMYwP7CIvloMC8YwOlPxV4mvCflKZAaVDhxWdL7lHDPT/6t8mQ/QXZxM
         TqnOQuhS6GfnN7BjaYzK7aqyd3cEkrrLhVPXfAJMceufu22tAJSmA9pYLsr1NUlvHTwn
         2wdlCHyhkivpmV5O0kvaC9wb83GW3v6IkOkZPzdUkH9PxYSS7q7Lx0jZ7lSUbKcQT4W6
         BpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265965; x=1797870765;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYaJe6yF9AqsB1g4s8e/uvYvzGeKFMzcQp8OHVpg6yI=;
        b=b4lTZZ0s/SyITAdPPj6tAigvX4ocp4pB5Kb7PkU7H5TsgBUdiO7CbYJIAWayuUvO0A
         Qq5Twt0ytwlOR4dfUKpxv3FAB8tQwytdPuRiDn52pATPNhIOMKGMzgW/ZbGGkB6BDUBN
         cgENsOlnaI1w25eYTD9OJQK33TU8rTNGanjpAoD2O0vwTJ3J+uLXmMgRHwqUvxmpaBkv
         MxLwV9QkGhBxtijMO2veOkBWbRiGI3VUMDyJpbkWdnZgp58nEB/cQ5tUXbKgQzE13StO
         RwxoQmsviF2BYQnMWtmsaZaRzXG5qkO3iQLzz0J317o03B0VjIV5PwvbROK8ajxtmnOY
         Wyiw==
X-Forwarded-Encrypted: i=1; AL+hErHUCPQgsutt1zHdw6/814JmCjJnkBWRvDb6X8JS2Mj4jGhiVzUu9SX2+yziPv7QB/LwKLO5kRcPEAFjmvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uE4FBiPLVwVBxLMrliH0tv9CPLUtwHFNwNeJT1UMR+FsGxUYk
	Yo/bGbNa7Sc4CbE06enih248EIBMlRsr7QJ9noKQ45G1+Z14H7KkgfDRMWWldXNTBU4=
X-Gm-Gg: AZFdTZfYofHvUVlFBFQvRRyY6Dq+b4p6kaSNchRlkjW2b4eL4DPVmTuBaoeHXzOyLJb
	SAvrLtghdP5X2t0OQB1fRA/m373pYp6UjUpJHIY9Lrcjzk7JljVmwnpSTYxU9S5LxUMHtD9CUIJ
	aRCPXax22XszzZvN9YK09Xc0IK2zVuRZ1Ik8NoFzOhdsZs/6jQgqzRW7iePTWaY2Z7R8rG/lAvI
	wAfHT4Q/qyRewVCV/+DMG8UlQu03K4bI3pO2WkYLJkDYVoJ18zOIRotZTw/2Z1ucanavOgLxSa7
	WGrc0VeXFYVsxh9wfYHHcxLiKfeogBGGUdwwPSPDW2+K+W4MpKpO5ST1Lfr4uxVCQJGMhrSCMRg
	rW35ah4VCKRDUkTAfO9RbF3+5sD4xYikxhz66aogOXm0AzCykTMLAQSrVcSi++ogM7QTiqfQFwh
	dgq2m0VdYnOhq/iKlAenAPlhxVTIo0lnQ4tt2a8ntlQOTnvM0ej8R8+H0w9vfxbCP6rmmwWhkl/
	KWm60EAfhT+Vb4oXKMDzpBjMv3B/jmMQbJV2sGaYSEKFdF0CeDBthdyXnjVra4fsJmBPqKw6Ttm
	ZAcqmzaqTk7f3maYhdyKt5ge1bfq7un/YO/VqFbwJG8q1Z64nL+RACHZRnbg1Ip+Jhl9FDLlWQL
	lQAQLOI2zpt+R/daXWl0mhkAdF19tqc1K56X3nYFapGJp94iq4A17
X-Received: by 2002:ac8:5746:0:b0:536:6946:748c with SMTP id d75a77b69052e-55eab5b3a59mr130029391cf.53.1797265965128;
        Mon, 14 Dec 2026 08:32:45 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e19c9sm44627241cf.2.2026.12.14.08.32.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:32:44 -0800 (PST)
Message-ID: <6fdcda10-eb60-40be-9859-ced11c465597@gmail.com>
Date: Mon, 14 Dec 2026 11:32:42 -0500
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
Subject: Re: [PATCH 0/2] iio: accel: Add Bosch BMA530 and BMA580 support
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <ax_NXTnmzUnV3o9g@ashevche-desk.local>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <ax_NXTnmzUnV3o9g@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 6:05 AM, Andy Shevchenko wrote:
> On Sun, Dec 13, 2026 at 10:13:27PM -0500, Haipeng Lin via B4 Relay wrote:
>> Add a devicetree binding and an I2C IIO driver for Bosch BMA530/BMA580
>> accelerometer. The driver currently supports acceleration, temperature,
>> a mount matrix, and selectable range and output data rate via direct
>> reads.
> 
> Why a brand new driver?
> 

Hi Andy,

I considered implementing BMA5 in one of the other existing drivers but
none of them seemed a good fit. BMA400 samples are 12-bit and the data
and configuration registers differ (BMA5 samples are 16-bit).
BMA5 also suspends through a separate command register.

BMA088's accelerometer is closest but the data, configuration, and
power registers are also at different addresses (0x12, 0x40, 0x7c/0x7d).

Folding BMA5 into one of the existing drivers would need separate read,
configuration, and power paths, which wouldn't share much with the
existing code. If you had a different driver in mind that we could fold
BMA5 support into, I am happy to explore the option.

Thanks,
Haipeng
