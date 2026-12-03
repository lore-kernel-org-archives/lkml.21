Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276211;
	b=DKvHQgCDIBayLzNXs3ttvXNv9CNz2lx7OmQdtl39dC+wUwV7MI/bNq7Ms0eK9PKgEm53
	 uCyIRWGKn01+XVXFKsi8YCzidTHGCUtR6xpGW0fc+X3Jn9mejQo8jWJF8sdzuPNbWRBb0
	 DyqHghMWoNH9yWbXHJ4nSmqmRx0FhX+ZeQDXsriOxLyojzHrWEGy4aUTBD5MJdZY0TTGJ
	 uMvGCvTCsWJ3cfGNUKI0NjXGiI8efg/JqBcQ62DDPGpHfzjNUja9G0E3YxW3Oozo6RZg0
	 QVKyhC36IIaus8tukQyfpS+XwR75TXLIAzT9WPuPgedgJtY0dF9WKaPtj7wAaLyHDvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
	b=yGkYgE41WmRPceK9NadBfCjYyjmT3xyvb/3JFfSHd13j8w9dPFx+zRyi5bNa7bJYbM6D
	 1Ax0knnfq0O03FVtuJAYD/2YPCtbYX+hmfoD1q7CGWWX+vT4J5wJd7gC7lm/BPcsn/SjN
	 qiBnRdPF7oDmqfIDB6mBcV3ShOKp65qJ4uuKoYyNnQrutzm9fh0xFlHIiMYkyd9xYFDLf
	 m/5bGCrp9rdyNHBA5KNk5w4v06nAfshPYxQZfcBFQtX/3nWqRH3KgWGLAr9pwW/EwBUiU
	 +0ClkHzzsAEp7Qt8vAlPliKNdL0YEbq8FT1z3W9AWUaweSAbMb/wwdA6hW13fFvVSBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q2hePNUn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6776B606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6776B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q2hePNUn
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso16629640d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796276210; cv=none;
        d=google.com; s=arc-20260327;
        b=gvQExUCmkYrqy+2sP88NnfBEwEBUk9Y5nUHzo0fQyoda2Q7dhyW5owzMZNtMJWqR/j
         gxbtRZK0Ye4jA3vaRR+w7/+2Z30CT/Gx3DS6dLeWnGtZ4lUfOYO8U/cP4yPzEt5byaqq
         IaPZ8vuOSW+JDc1sWxlomads8eYyfkivVp11+PMCPwoL2C6lh1hBa9yyca8sVUAah7Gx
         OWTZO5BmrqmU2VUpjI29A9WOV2SpLx34H/liIA3asMkK9VaUI1S/bds4y6jwlFLoTFyr
         YtCQDKDyGRE2pDpcAxNlyo/KmrGamokunuGnouFHGpmhXQD7/KXOwKgbJwqdo4V2yus/
         pSyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
        fh=CRMDhR6fIzyfNusPJxHba1pv2FuSOK6yp2/xBTjITys=;
        b=H1DL3OmSmdXjT3USOMGYWWtCaV/Y9lTLsWnlZeAb1eW1eRxjmIXp3sMW1VuXUN5mP6
         aaTIDc8V2hRI9GOcxXR6bKfK8ArbzuGR3BPlarq3EgcMfPryvYY2hOCKpiIy7e08D6TM
         WZJ48SjDK2z8L4OIu4lsb3l4nDCubJrVoNI54XyYzOO/fyWcY9exgaAy8xzeakM3fpVx
         wSwx8vbqDlK4hCO4aq6D/msWgEnuKX1GbwQ5ZqCgxI0wYACEKCpWLQS/iEBBHH0iQ8M7
         u7r8AGUEoNfVuQESYD3/ogx+VP9J9ppfCV5A0uMPi/t7WptsFy5kc1xpquA3mBIsP+yd
         44uw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796276210; x=1796881010; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
        b=Q2hePNUngD4zsP3KXs+RBRINYOEvt31N/R/q/00A7Wda8/JKQBiGqGK/Fdw03Rmauw
         OkXpHPTpU6qtKYB4HE4SEWBndPs5Mkm5bGOA06x54KQOWk+Dw40QGfzHxawslayL0yZ8
         vhXFab/SQrP/3sOKvdcH15XsmVUx/lzYIE+Jov1gkRZrsq9M/p2MIg8QUebNa9purJqX
         E4N7BwrZae0Ywx/FeKj0uBMRG+3CDz4gExSZGdQKS4aGljRd6Us03P9OvH1DN5QrQqSx
         n4/Aa0df5l0K0qgHh2f9SSuY79aqgLndlPxplnWCQvgfnBpuYuISFgFVDt2o+dC7MnqR
         3fMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276210; x=1796881010;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
        b=SI5PMI4e8vu6P6bohf9xmEvrIsffWk9zn9Xw5rrPORpl+kHb4pjKFeXCxyZE4JIvsX
         u5MnZkZTA1tqgAgs2o9SiJvegnNdbd1LqzRoLD2ipJHUTh1OjIYPD9qvRMXWcJsWSpmu
         zDSOJdHzIcKuHevqxUFiiqEtlwrOAPqCxrEEZt6XKhMMHnOBh/myN523XjFVx2EzSt1y
         hMcd8khDVnyCwonA80vtjr2inXb+V2N3m3XgmJnSzHh6hyTtq78rBatXZunA3VPhSSni
         e0h8MrxGN9QGRkscFAckfXJo72CzmhUnp3ATupgPkUxLmpvUfuKDhnVcwUHBWWujnXog
         saxQ==
X-Forwarded-Encrypted: i=1; AL+hErG1L9n6tzZtPTYeJl4bPf1b1FX0sW1nU8KFy4/0MXrvrTHCuLsp3k6niSCmZHh7kn/Sdo1VETSpv29r/K4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KCtFF9ADEhC5Q1uD2msCx4d+T3yW2NfiJms+JzDPWPnopmxUt
	0FN/KrjOkBW0uvT10vaVqVLDGx9ai1liYkVFoD8gTBawAIW+Zzg1ZlCYwNfDkqHw+6oXkT/P18D
	5JIaGsQutIDfMsE4WsIMoLyPPldTE5Hf3+K+K0b57
X-Gm-Gg: AZFdTZdb+VpHVDN4XTsLc0cSUyUzk5+vh2k2nC+uWBbNHBJ7owDMkWia23p7skDEKMy
	eypvdp5uh6YH+OjMW5tCZIzJijvRC0yRqyDFTCAZ+ulDqSANb4HlAdoyCK8a8+x3iGzbCiTbc2O
	q9jA7VpKAF/2H5ivr3kZePHM9wpD/eDqiIfmSV2+nqRTwlZLY6kXeXZrB08LFT7tpt7u9NvdPW4
	P2BhPC+3TW4X4Mo22QdpxXCV/a0vz64yuhupfCZQU/7flDvcEJBLUtxEbObKzDSw71GFfnPjUtZ
	QjBfg8RrQZ0GFV26YCcwGok9iH0/2gwfHmfjIki+c53670TNRpD2cNSaDSA00YnsGCDLmTp60y5
	kSF2f/wW8Uy3IKdRABy4ta4la4YOgbYC6oXX5BzT/Uu0Sjhvi8IU1nkEeCIo9159rYxdfWu1cji
	WBAy7nVt3Lw5lpwOXD9u+PS7SHEP+WiTfUjyXLcQgzfFJO6GM5/TAx6inzaHgc72IiQbBh
X-Received: by 2002:a05:690e:12c6:b0:672:99e0:ebf2 with SMTP id
 956f58d0204a3-67df44b9cbemr17601758d50.138.1796276209824; Wed, 02 Dec 2026
 21:36:49 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 21:36:49 -0800
In-Reply-To: <20261110105158.975652-1-wakel@google.com>
References: <20261105030834.3318480-1-wakel@google.com> <20261110105158.975652-1-wakel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Wake Liu <wakel@google.com>
Date: Wed, 2 Dec 2026 21:36:49 -0800
X-Gm-Features: Aa3M54pxEhfR8UKOVRU5r8g4X80sxNfktKngXJIyQlnZCCnxtA8GCI7X97rW50o
Message-ID: <CAOcRiAHYYtYXE=PD9NMfFdOiD6a8ay71jE1NdJbRV-nyUy6cxQ@mail.gmail.com>
Subject: Re: [PATCH v3] selftests: rtc: Support harness test filtering and arguments
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-rtc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alexandre, Shuah,

Gentle ping on this v3 patch. It carries Alexandre's Acked-by and passed
Sashiko review without issues.

Could this be queued for rtc-next, or taken via the kselftest tree if
preferred?

Thanks,
Wake
