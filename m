Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320484;
	b=2OjAeymSEGidvcYdrnwv0lF9O5qWD1ie9Dh3rnTfJqQBSydOTHrbTMd5nrAO1RTrY1iv
	 C8k6H22PTuZ7C+ElY570tWOo81XUEbckYFOWsIxIfa0zVCEi7RcNVPCWLYLJ7emOngSTA
	 9vO+QtrmOmMorGDWzu6eyULjIRamEQVlsUQPx5ETevsyZr0COEAI2NyVNtpjUjGIjZbYK
	 O9sFsbCpfgxrmcf/MGjS1NjGHVYBmW5g9UzArkvVdzUNJpuJcBm0Xr1DJppq+JhhKm9dI
	 lqedPy7iP9pgQGweEK85btUnp16kPKnwVimeL5s0esV0Mh54mvoIS6JZsTSJRlhVa8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S616KVkarHoVt3/B6RHXEb+coHSNSEVzBGN0P1Txwug=;
	b=3mLvu1FYY/MkWXOjuVZEKnUrivO1NZvgvblTZjN0KUWXoQw5QwiplybefuYkyEbxZGTB
	 iC2C9aKqP9dEWT9MzXBxrI1iVaYNpi2Q/5cxUSvNGBXbLB7UOdNMSmnOishHQEdyLbHx2
	 DQixrq4PTPF1gt58oif/vbwfIFPSsmfwQQLndM9lG+0O4ELT5AlwJKLGCyGwuYELvIDYV
	 RdPWG733UJZGZtMCmG19lEDXNk7wAOUVISOeyvy8FFYluhfhMi3I9sK8GIh0Xs4g/v2Ud
	 /4uW1oikPWTMDdaqhkGo2ZU1m062kAY+OmaijpQAAzorbqftztlCbR+JA9uY0XpSzdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=husquinet.net;
	spf=fail smtp.mailfrom=husquinet.net;
	dkim=pass header.d=husquinet-net.20260707.gappssmtp.com header.i=@husquinet-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fhqCYIkA;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBD6606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBBD6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=husquinet.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=husquinet.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=husquinet-net.20260707.gappssmtp.com header.i=@husquinet-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fhqCYIkA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a358881793so87921f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=husquinet-net.20260707.gappssmtp.com; s=20260707; t=1796320482; x=1796925282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S616KVkarHoVt3/B6RHXEb+coHSNSEVzBGN0P1Txwug=;
        b=fhqCYIkA/AgsG+dC5kkbfEUYUrqX13NcwCGSpluQtBycIKpaVexUdz0+5lnQdR43YZ
         ffamoC9vdZz0cYxiBr+CJPUD5s5AzsURB6du9COoLUQt2n1dm6oa3zNylgNR4BZpPGhi
         F+t4XaJdx9y27fEn7YCTX9fZXr4cgn5WVv1eqctBQO5Uc2J/EC1lagZHK8Qs05h5+aSY
         YfeCVg21jeEJIZnNSYZN8de6y9xhUudsYp8fnltWpbOq4v3PNscF6KlruxOJc4vjipjY
         n0MTH9vnDQ4jHuF6mStoA/s33kd34ufZdgmJH2yhNkXpXP8Nh9BRGE6O6aJv3lo+L6fj
         Xwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320482; x=1796925282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S616KVkarHoVt3/B6RHXEb+coHSNSEVzBGN0P1Txwug=;
        b=GiSCtFBrFRR7c6TXDGrf4iJFJbnkUdQD2miHR/XaaKaLceVTf0+Ek3vz0HprsEonfg
         M2s0RP774gnFhxXCY0LVej0BJbFfk48/pIr2IqbaYGS39xqDCQPpMa1KCH4lpYuH42v3
         W5OD20AodesfRwVDQl5MXDb/areTvkAuz9tpOmZhgZ7wMUeGpEsZEagIP31wuOabcapU
         sTe5g45Sn/O+tFu7Da0INOlVMG7PxRMbxJX8itarOAQoDMHoCRoeUIpRwplQPXG34tFf
         ROid+Y4XQQJ7A/VegrH2gDOfx7Qiz8Zi4jcv9MvTjI0GRcfaIkmur8xcgAQk9Nl7Kvl7
         KHTA==
X-Forwarded-Encrypted: i=1; AL+hErGjEAph91Fmb7AfPkm8oAnYgcqqsUj59YdmMSh89IyszM9mPY3uEJLK3Gxr4ngdSAbfGQMuADNfaTsTHkU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Q3UF5FBTED0GWr6qOOrGMPP+HvsJuepQ3HmAECwLwYs/R4ut4
	A0cobm6xnR8laKDnQXAbG+9f7dlHzR1bq6nXRz/NSFURZ6JBLN/MBO5p92fVPv73Lzo=
X-Gm-Gg: AZFdTZcIuwX6BsmEeM8ZKzMUnwhusmLMeLRWTMUCczdWje0CWO9fvDuS431ctjCnkAe
	sKvVOQzavYox+PnuzVh8f6VMQqpwnRI+MHC0hjC8zNgxy1PIxvGwIjgovEg4DGQVG0BqtNR/cZK
	r5zC0ps48YZVecobvH6NRbDAGxkD/n4cxT7GbJUwqHzYXzVDjHIFFW9NCFTadOiUbZg6Wo+5ZyW
	hv//q/e4n77MI2gKAPqrU5xO69pQvqyDD+0ziWOMbI26Gearf6z3xwy8uLvP+28oktE9gPAs22X
	q0mYbd9UT0aJSaxArTAFx43q3u2/BNWm9KfPjNgqLl5kFloHMTNxdSKkiMou3H35V0qNT2uCNhU
	ZPhvuaRjcjE0gz2D/A9DE7mRp47FpxdZlXZlHd3dYS8tGnd9eeA+YiQP3hSw9nrKDbK0Dsw4ZFb
	ITYsSm6VaFss0JjRmojKaGWnN8hwCJYKLMvJmDHVBFzb6W6EhyLZ2sHRqn1unw7xNakcWP0mHj3
	+WvOSit6GJ8i36w5swdYE1wpcDFaXioDD/VvauFDDtOvkz84PDEZiAJ4CPlpYUqb2OrYkkPy+IS
	dwOSgLNwg/Py7anb63IZkj4vpxeKkzJe7RHielklmwev8N9ts6e/1FjAaVw6Grc74/IbivgiPp6
	mSxZAMxU6Gpz+zGTSbFepaqEuxpY5UndvNAKGWExoPu+7hJH6JvT9dclXvy+ipQ==
X-Received: by 2002:a05:6000:2893:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4abb47b24e7mr86358028f8f.24.1796320482182;
        Thu, 03 Dec 2026 09:54:42 -0800 (PST)
Received: from host.dynamic.voo.be ([2a02:2788:15:fabc:e0a8:cd9:d9a3:55df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm450293f8f.48.2026.12.03.09.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:54:41 -0800 (PST)
From: Florimond Husquinet <florimond@husquinet.net>
To: sabri.alperen03@gmail.com
Cc: alexandre.belloni@bootlin.com,
	linux-rtc@vger.kernel.org,
	jstultz@google.com,
	tglx@kernel.org,
	sboyd@kernel.org,
	mlichvar@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: class: Do not inject sleep time without a suspend snapshot
Date: Thu,  3 Dec 2026 18:54:28 +0100
Message-ID: <20261203175428.7248-1-florimond@husquinet.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261003163138.14221-1-sabri.alperen03@gmail.com>
References: <20261003163138.14221-1-sabri.alperen03@gmail.com>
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

Hi Alperen,

I independently tested your patch on an ASUS Vivobook K3402ZA
(Intel Core i5-12500H, BIOS K3402ZA.305) running Fedora 45,
with the RTC in local time (UTC+1).

I built patched and unpatched kernels from the same Fedora
7.3.6-300.fc45 sources, using identical reduced kernel
configurations except for CONFIG_LOCALVERSION.

Using your reproducer, I obtained the following results
(clock jumps per completed test cycle):

- Stock Fedora 7.3.6, rtc1: 7/26
- Custom unpatched, rtc0: 0/30
- Custom patched, rtc0: 0/30
- Custom unpatched, rtc1: 7/27
- Custom patched, rtc1: 0/27

On this machine, rtc0 is rtc_cmos and rtc1 is acpi-tad.

Forcing rtc1 was necessary to reproduce the bug with my custom
unpatched kernel in these runs.

All seven jumps on the custom unpatched kernel were accompanied
by calls to timekeeping_inject_sleeptime64() from rtc_resume(),
injecting approximately 3600 seconds.

No such calls or clock jumps were observed on the patched kernel,
despite several short timekeeping freezes.

There were occasional automatic wake failures with rtc1 on both
kernels. In each of these cases, I had to intervene manually to
wake the machine by pressing random keys on an external USB
keyboard. None of these cycles exhibited a clock jump.

Full results, methodology, logs and traces are available in the
Fedora bug report:

https://bugzilla.redhat.com/show_bug.cgi?id=2543517

Your patch successfully addresses the reported clock-jump issue
on my hardware.

Tested-by: Florimond Husquinet <florimond@husquinet.net>

An AI assistant helped with the investigation, build procedure,
analysis and preparation of this report. I performed the tests
myself.

Thank you for your work on this issue.
