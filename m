Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259033;
	b=ytTml0LEjkx+Ja2Sx5REloCsXjkBiqbp17DYWfHwoQHcP/78vshSWGCIgeFF4kw9+lDH
	 jP7GjXUJWfcUx5mvA+/y4I1MEaic38u2+kHx9uEexFiGNnSaFxD3Tq3NZrl3V6zd/fCAq
	 +Dg7DAGw+mLJ8/lq9re3Lvgxl6jK49cFhqww2nor0Z8GjPKjScamcubt4v15/acbisxXY
	 VYchNZDwyjOSXyXaYfes8FvRtJkCmNvmXa1dZcvwj9bAHQR/+pdZ+mGIOOg8A9ZmyXCN5
	 hRcjPOXCB+mFqaSsrkqZwy2pa6tSnf7981Nd1oeVFdnLye7fNqk4SyWtek/ikRvYt3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fnt5LaP2iQ8nNv9aYwoo2lm1R3DrzUq4Cm+l1ObeP1M=;
	b=lFevgRTgpcwbqSH1PFHQmAKbCkqroRsyZx50Bc5La9HPEqr3G+YHsihO71jLxhSe2O9S
	 1zLz7NeSo2QnWu0I7YlYk1p8/kMi5HepAUSjb+840x2vCnDWITw1nZWwaoEGDVvqxTE0Z
	 nopUQFaI9z1zOmzpGFoa35PTicId6baPFZvqZJbZwIqi4QrTYSmUSNpoEhxnvx28En+E6
	 cJQEl7sJWYpc9b3ofd/Uzb8Hwx7pHlqS+rR13D4BnY99Puk4I73r6m4J9q4pO/ZjX4b7u
	 eWWimS6VPD/Mzb/tcV178xlvHSNEtZLzcLeIistBMjZ0TTAp7abqWAT5WlY9nxrskWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIC0LnMV;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED71606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED71606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIC0LnMV
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso27797295e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259031; x=1797863831; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fnt5LaP2iQ8nNv9aYwoo2lm1R3DrzUq4Cm+l1ObeP1M=;
        b=MIC0LnMV3xka/WtP9W3aXtaC59hQt03mu9WYXh35WMnT8l6s22cJkR4aRlQDXmleE9
         WM5VMt+FoJ0Ldh7KHT+DgzBwG5qRs0G1fFNut0DQOnYew6UMxFwE3VHwJhbiy5XSFDYy
         igw4AHpuj+CSzKNu59mf78rS8gmCt8JaJ9SKZlPJf4FPZRNVsHDBnJ/ZuRKEEJcqxxp4
         8Q5ES7uu68VSLex99TdiIpEAfGabstuayTeBUJ52S5Wvr9oi80+koY1ylKSOsSNjb5dC
         bp2J18ObWI9oHPDXcMlWDcqvDpeL/vJLEB+TMDMQWFO5y2Wxu5cmpyEjMerLJcUeAO2O
         5kGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259031; x=1797863831;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnt5LaP2iQ8nNv9aYwoo2lm1R3DrzUq4Cm+l1ObeP1M=;
        b=ZqTeqRKMra4+P7kTjynLiQd0dSGUkxKQedKdB3PEfiXDmTF+vEXWDODOUJf/jm/XyO
         FnPVLtG5LlUWOe1UTNYG+1I+RalHmXj9b6nOzh/hzNxX+JIxQ2wUn2WawIEbNPOTu1+i
         ee0DeFpF4jFPpWtmO7oiKt1h9ffqq3ferZbraHOHHe8QDDSFYT8/ewHHuUs5ZVBj4jK5
         aFQ4MbthwZwEQcU8nKzk1TgQdpzyxrAzrcfIX1FjArY5kYvChiVKc/qAg5WHx6oExd/g
         VZz1umqQDU32wLXK7GDdo4lYa5kQKnrQkQ2v+uRVt7eCCoGwk0Zhpj7izirB7+rnfxeO
         iu2A==
X-Forwarded-Encrypted: i=1; AL+hErG5/eYFJiCaScxUyc8BvcM1Wfzt12h2aCVFam8It/mjbAxTVF+mCmAdq6ET02WjUE9/TQr3xCJOVKAPPco=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dC4WFYAgyFW72aQxDlY4Aod3b1ViEfxqOqbvA69LfdcXsUEo/
	dGl3GvEZCsXYhGXcogeIZRvhUiCS2nCIdbcPun0mpqBU8fuK1zbk1e0G
X-Gm-Gg: AZFdTZcHpv8/gHTw9dsC8iH/8c4iHnODq735owkE7kQot7ugRGLSgxK/HoYfzis4eXP
	eGWSzCWrzfpHu3MRuNeH8zfb+vzXh8BruP4LLZ2LHtxJ6PqLWnYum9VEgnp22QmW+wGC9WHm0j0
	thlyyS1NgALovlNSIapJr1k0sv/W5V8M5UGP0tvZrSSCgUEdJhF4M+HsT6JNJVl4PUvSh2meksk
	AjFNWTZZVFZLCkCAzkz8Pf2VDFTldmMZFLCSDfCSYwGIrSUey2BO6/YlG+DmDISh+AHVTdttMoG
	RqXLIg89+cQf1dgLJT6KUWBYQIW9aAkqpL5Qaz/DEuO9JRXpZ/4zO60WbZzquEWOwHDZMH+naco
	g4TDYPVkx4XnCtFsARFy+HWfjn+mywahQCxZPilc5Jv5Z+GpRrnPv41FM0czhmpK1wTkZ3qSHy2
	yEfOh0juE3mzZr9gi/T9fojTWGJymsoaoqGBxEMlspKHPW2LRU/hsBHEKehHsUcxSUAzAn8LtNK
	Yj0g26lLhihpwIn31+NYzK2DE5Ubb7EKjDTTwjd2BCvCQ7g7UBKber2AxEKHERifIEJ2IKsegE+
	pZaqYL2Hd1V/Tnd0Hs/N5fk=
X-Received: by 2002:a05:600c:83c7:b0:4bc:355e:a1e7 with SMTP id 5b1f17b1804b1-4bc36818cebmr112368405e9.4.1797259030832;
        Mon, 14 Dec 2026 06:37:10 -0800 (PST)
Received: from buildbot ([2a00:1098:3142:e::8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm3834695e9.4.2026.12.14.06.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:37:10 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:08 +0000
From: Dom Cobley <popcornmix@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>, Pavel Machek <pavel@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] PM: sleep: Do not mark devices without PM callbacks
 active on resume
Message-ID: <ax//FEXqGfWk0NfO@buildbot>
References: <20261102-b4-pm-sleep-hibernation-fixes-v1-0-51fac96d080d@oss.qualcomm.com>
 <20261102-b4-pm-sleep-hibernation-fixes-v1-1-51fac96d080d@oss.qualcomm.com>
 <CAJZ5v0i4ZpQJQ_9kgfdT=h=UQj6L83G4d3_eqtxLGhjidwLr-A@mail.gmail.com>
 <CAJZ5v0g3zU51Q4sQvmTNH-Jtycu1D5Qm9c6r2t_DCp03ePzV-g@mail.gmail.com>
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
Content-Disposition: inline
In-Reply-To: <CAJZ5v0g3zU51Q4sQvmTNH-Jtycu1D5Qm9c6r2t_DCp03ePzV-g@mail.gmail.com>

On Fri, Nov 6, 2026 at 9:05 PM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
> So yeah, smart_suspend should not be set for devices with existing
> runtime PM callbacks even if they have no system-wide PM callbacks.
>
> Please try the attached patch (untested).

We hit the same problem on suspend-to-RAM on a Raspberry Pi 5 with the
pcm512x codec (HiFiBerry DAC+), which has only runtime PM callbacks:
https://github.com/raspberrypi/linux/issues/7844

The codec is runtime suspended when the system suspends. On resume
device_resume_noirq() sets it to RPM_ACTIVE without running
pcm512x_resume(), the next runtime suspend fails with "unbalanced
disables for 3v3", runtime_error is left set, and every later open of
the sound card fails with -EINVAL. direct_complete doesn't help here,
presumably because the sound card device, a consumer of the codec, has
system sleep callbacks.

The same pattern is in a number of other I2C/SPI codecs (wm8804,
da7213, max9860, cs35l33/34, cs43130, ...), so fixing it in the core
looks better than patching each driver.

Your patch fixes it: repeated suspend/resume cycles with the codec
idle, playing, and just after playing all work, with no warnings.

Tested-by: Dom Cobley <popcornmix@gmail.com>
