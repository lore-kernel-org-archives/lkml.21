Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165216;
	b=t1xks/XGxfD4A4hVvVXy0gIycklqwIW8MUSBx8RPUznm/o9iCY6esUAI3MO4A87EaKLQ
	 At2Pe6i3l4ZfLnjtP9swYcnYud2rKoELVUOgL2cgaTN4o2PUiW7W5M14IzDYgiZ3aHmtQ
	 96NDMip1II86aCLbZCQreStGnRCNI8A10NZuPScgijFn7iSgPyKrlm59KQKyepoqyTznB
	 N+3n1/x+TSz9GBVT+ZqAlfLwAheAHnRrSyg7DL14nABMuFZ4ZQt9tq0dTBZWhgRSeZk/n
	 YZsVf4hR9h6Fq+Wj6RkcymtEDnkYOZYUxiiyWeHE661fEzxlabVx6rIp/Taqtmujgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
	b=GjzohG5/W0iC5Aep8T9eap4TdkiGQZvo5KliYTMTjRvwJj3t5jjEH9KP0szMGTLmfaDX
	 iOkd48zGvPWwgJ5F5rdRc26vdbsC17uncRzJji0Uwusk3JhkYgmtQTNrZ5YaFNdShvl8q
	 8B7HBea6BkhwmINZXio3WvIvP2BLN7dObt3dD0JQalU59G3rucdG5C9s1H0TW8OpH57GV
	 3BVpez9Cld8jz6uIkc0ENS7Yo635M6htV8J1R7287GpzrjzEBKSyg9Ew3SHbmNkcWIbzC
	 4cuMrEOd670AAEEfEAWKztefE4I+niUo7awWS339IIMxAxTyciaD/hJ8LQPRJcek6DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPE+iOvP;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 90798606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90798606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPE+iOvP
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4568731c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798165216; x=1798770016; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
        b=NPE+iOvPkn19Txg16YTn1ARrUJtF1vYm1ra8ujlws82t0EpJ2ECu2pjS2RcUDlXRBR
         iYrPJ2ypBJ6KqhRel4hsUelwfNJx1zMVdvYfeHuakQesydUZqTmETDi0kgiCwCpRnnwI
         VgFc1UjBFaDAA8pXMzl2w9NJ8uNL3a/PoJaQ3snK9UqSMrDhXjyjHcLwRBSZB0pRfKoL
         y8+WmkD1q+pf1xJV89SPMyqsQ9+8fUyzt2xQOnuqZ84UGcfvajx8deAopPDU4yaMA/L2
         kJaIiV13tQZKH6jE4AR7OuXx2TMDTXRiwu5OyG8F6Z6BfzGXM4ZFRclbBgoL/VTzw9Vd
         nF6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165216; x=1798770016;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
        b=d90OWW7RSiYncfSVYljN9wDkylo5Lc23qY/KTm0EuJi6ZqOw/RANHMlZxeAWAgfvaR
         3zPwrWURooEsmsvn+yfELCHcfFNPqG2T9PvojSLgSURZ809BlBLhRDLMg0v1oSivWo6m
         rrC0ItnIznGPQKARJVc4qH8N6UoHYcIemgeSMXvIehWRAhOiUpZ60KhUYdl+/LdjVdKT
         FZJ33EkTWJh0XkR3eVSOQ/bZBlb39apNrMbElLe8ZFpDxVInVRr7EuhtOLGvQGiJlv2q
         uz4GXQtDm80iGUI5+jnAgCQzdaEdwlsA0SSYDgPrWfYyCScL6Zr/ILZGXAS9dH4TnJ6x
         MZNA==
X-Forwarded-Encrypted: i=1; AL+hErHIBth4y1T4OjHLkJU5LOinmFOqxM1Jnoid5T8/JfmCalZWncgFX/XLqq7Kk+SQHcuinUdELdEZ23ittJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwhcYCx69YBIL/2jXwAHtkVLOTGdLr7h3Z2hNYl++qLutK2QJq
	AYc8uYFMxUU+C/JhvkL6AsMuTZbqSbLWLzsqOXuTUa0oJOXR8NuKCV9yOv5jlA==
X-Gm-Gg: AZFdTZdf2UBLaICECyXI+xhjTEarUIJ1nCQWMBD+7BG8RJz38peeUg0KYcn5VvUOFkp
	snCOWNKUZS6LiHNSa6cbUrugxniBowBgbpLlH7/e71sjM8boeX9eCrxTZjmSfBG463BC+uQq6vj
	wfxWMh6iWhbKdgk7fnica+uFg6b2A7WfEXiI3ELLRpl723Vwu82LiAgGIyETLO0uIR8is57+HLp
	arLHqtbU+qQR/GF5OajzsaVE3u+fmXegoHyISKtwesnppmN7Y3gyPT0lSXvdrSVFzh3n2PcctOx
	K2FWUS+ECBczsBabFC3hyTNuQEFnltX18dtlfR7wsVj5dIz+GbzmNOq63vxZtIsW3YfKsSe3kIo
	FW4lUojT9n9AmZeTh4TSG8V4EmmYPA1oNKa4PdMmuDfEChCQLoVHTf8AMBQnPkQK2Eo5x8IvT9y
	JvzSzRfr+2H0E6DLvs5c37cfnltmM+Cjv4umjHZs7a0yWzM4bms6iMnxEDr84UJbqDEaa7dubED
	zFRsx3Ckm9gHioeBCfPnad+XqyhiCAMx7nf2+ht0WZiOa39qowUfjzgTzSbAw9iyr4zT5M+qf+x
	vwVY/NLTzK33mTLxlzASCIrYb/sruYTewOlYypPHMIf1ex9BFciIGR8XY6X7QQu06Cq712yaurI
	B6gzrLTkF5XUC8g==
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr14673526eec.30.1798165215484;
        Thu, 24 Dec 2026 18:20:15 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm62433701c88.11.2026.12.24.18.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:20:14 -0800 (PST)
Date: Thu, 24 Dec 2026 18:20:14 -0800
Message-ID: <a756e6e6795591a589584304dfa8ba9f@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Guido Günther <agx@sigxcpu.org>
Subject: Re: [PATCH RFC 0/3] Input - Tap to wake for FT5452
In-Reply-To: <3e1eeb64-5db2-4c68-afdc-1c4992a08124@ixit.cz>
References: <20261104-ft5x06-double-tap-v1-0-5a1bd80449cc@ixit.cz> <3e1eeb64-5db2-4c68-afdc-1c4992a08124@ixit.cz>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi David,

On Fri, Dec 04, 2026 at 11:12:08AM +0100, David Heidelberg wrote:
> On 04/11/2026 13:54, David Heidelberg via B4 Relay wrote:
> > Sending RFC just to validate if this would be the correct approach to
> > implementing the tap toi wake functionality
> > 
> > I've tested this patch, it does wake up the phone.
> > The second assessment is let device shell to react to double-tap input
> > device when phone is only in screen-off mode, thus the second input
> > device to bind to (when touchscreen is in the runtime sleep).
>
> Hello Dmitry,
>
> would you like implementation tap to wake like this or should I figure out 
> something else, or do you have a better approach on your mind?
>
> Your decision early would help, as for full testing is better when compositors 
> can handle this scenario with two input devices (when screen is off, but 
> touchscreen is not suspended yet and need to show unlock screen after double 
> tap, for example).

Sorry for the late reply. I think we should keep these two problems
separate instead of adding a second gesture input device and overloading
close(). When the screen is off while the AP is awake, the AP can
already recognize double-tap or other gestures from normal touch input
and decide what to do.

For waking from system suspend, we do not need to synthesize KEY_WAKEUP,
which also fails if the wake IRQ tries to read gesture registers before
the I2C bus resumes. Standard PM wakeup signaling via
/sys/class/wakeup/, like ChromeOS powerd uses, lets userspace decide
whether that wakeup source should turn the display on or keep it off.

What we do need is a way to tell the controller which gestures should
wake the system when device_may_wakeup() is enabled. If DT maintainers
are OK with describing this in DTS (similar to wakeup-event-action
in gpio-keys), a flat property in touchscreen.yaml such as
"wakeup-gestures" parsed via device_property_*() is cleaner than
event-* child nodes with linux,code and works for ACPI too. Otherwise we
can expose it via sysfs for userspace to configure. When unset,
edt-ft5x06 keeps its current wake-on-any-touch behavior.

Thanks.

-- 
Dmitry
