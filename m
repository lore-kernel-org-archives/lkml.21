Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798648513;
	b=JtF1uWUx7KP806culIsrXU46Llf9b3jyL/uScdot/zr61r39ilZ5cNhJ2Rk/5rBNaeHj
	 b+nipLmo+0ptS2VHbM7LRywhgnHomZaQPrBCS61b7+AuFuPbCCr9QMxjfkAObvjOSaMrS
	 86BP+bGp7Ty4wV1Sj7pukwbiqh0jpZmuR+hBMUmqNtEPFNET3cAxdmd8tYW4hwR10hzFe
	 IYkl4Ux5a2ywK8UXTlFxfL3uvpImMIzK7WTTvT2yFDfZK4xICAVwTj3KAN2UfyETqKW2f
	 +J1EzODxwLbph/DjlUYYFSJzwwrjj64190+iwVQ2LEhXQSBDYs5pS8qgnRCcBRgsJfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kcfmsMR4v8HGD7F/kKrMZ9808NFrmVl60VEKBBpDCe4=;
	b=wRJo+W5rRXly1KvTvMPrGkvzsOf6bv3U31sG6jgl6UCAfYZ9UPYfE0gDvhbo9YXymUws
	 gaPA0kAWPJO8YDY6aloiLhemAKOy6LO4qKrVuRWqsxc3D0doXklVqBiRcCxHaReDRQ/3Y
	 p2y043uST83tO9rlXZlHS2BuspFcAqLhjPZXdYKi1vAo7CKzKIv/ScfMtV9N3cDb4Of+w
	 6/cGWDHP5uECS8DzXy9ITympb1A7tGge7+R0mt2zlnAD2TNgEjPzGuhRLt9Arm7nqUGCw
	 gKVMru/XfpBMOJGTMOO3mz7JtSpmDUHq5A9Rrn4M8xiT/g2R7b0jkr/DCJ1le2Gz2uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6p+sKYp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F43606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F43606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6p+sKYp
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso8262074a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:35:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648512; cv=none;
        d=google.com; s=arc-20260327;
        b=BHnOZ041aYpiV2ugwr4I6UwrGC3NNsHqqfbBySbhJ33Z6QkQkZDjrwogBgS/VQkxDo
         +DWeXDTx8aRDmLnUiBqrZkY7YS85CmcM7lUe8OTXt0Bnyt+GPXib+dQjWjfhPCByeOiV
         5tpXLkqqZECw+dm3ssTI87FbNO9OsE+MEB9xNkUSO1d17uDRx1/1Nh6TUYlmVwqgnbKT
         3b/KCyQI0977DqHRDDLs8RGvP+9kk0PHZhVOy6alGdXjgtsHGIbEsDBHaGlzSmtt7RKJ
         QGQebYVrAtv7KQVMstMv5X2znrB78zvSuuaWfEHWiyXbiOkLBy1sJj5k3ZBDlcRJLkiv
         nlYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kcfmsMR4v8HGD7F/kKrMZ9808NFrmVl60VEKBBpDCe4=;
        fh=rJx/1bf4f5AOkfOTpcsp9Y/ftcPrmNw/HjNBEUOSRnQ=;
        b=G50+u8HdW9Agcg3WmA6K5tvZhLMQ80KQi/kJYzWJHL36pojLjEAHRq5A/ZxwWIVQbH
         4wUe1stvupFQrxM7i+yjh4o2HMDmIObN1h5ti9e5sQJcN7kgNGmCHUVw7UkxUBOI6dZa
         I+uWUY/f4rLeCqbURbCaVnaBzLJGFlTZV6tCDzsX3U/k8U6nvKepMOE3WttJT3zDEtDS
         1aJQZbkQRB2W6kf0yoMNeGM6jaUS0rqS7lHJmVd2xdfNWrgboczFW2hnNCNuu9D9JJ6u
         yCHJ8ayoX50w18a/uNcCxCqtA5s/4WjmX0XXzB4EGpJ++xDILp1kWtFFsUMaoTgCuwT9
         /slg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648512; x=1799253312; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kcfmsMR4v8HGD7F/kKrMZ9808NFrmVl60VEKBBpDCe4=;
        b=C6p+sKYpydJRY8/tHew0coeBRQJs1YxbRhbkbPYcZmR0qhoyhfxxUp3/ZcxWT5N8l9
         MHCWpy7DHWv/kTTCK5T/1xE/pBMpYNOqb1FgeAHEkNCtNJ0AH89MjX1OXQC/GD7Ohu6z
         Ra63j9NJ9ESppVZlGnrW69y39tbF6EUqEjf+vZCIlVVV9iT9HqupwEOmpfcduq6TeKQf
         HSkoh02JYEZsezPlZmUAW9w0DYo80rwQQE65VJ48qM6wCmb6oHMzNJ3lkYBsOz6gns1D
         dfUL0Ffcy4bReC8Dk9b0NDnVzqbbpJji3eplBDtXhEXBouPKd2GJx/rJes2kahS1Gd2T
         ChxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648512; x=1799253312;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kcfmsMR4v8HGD7F/kKrMZ9808NFrmVl60VEKBBpDCe4=;
        b=ea6agf7eQXzPFP/+/JZIjbE4c2tXIJPXDpVhgGLmSUG0/MlpHMt2G9aG1qvz7Naxe/
         Wf+gi3BecafHNJSw8hEnIK4fDG1f849H6ennP9azk7RlFixWtEuoyI0zDi2TkBllsxm4
         oP3OgWBDvW0XgeznmjQYtHfEo0ak9eRF5Va+nEhN7Ofhhlf2SYy6uraeEXuZfioQn9g1
         hLwFdd7oxihxEVHwuOMxOz9pDyYze3sJD2NX5rHOHEHGByBRhWNoUCflYCUscpIy/yPC
         mWH6OL199ryvRuPVJZTXzKzADoy+yFn9bcwX4oImkDoUb+hGl+lcNApHUuOfHasPxW6U
         pzYg==
X-Forwarded-Encrypted: i=1; AL+hErH+sLtY0A/XNiK/83iyrQCFgA0MUyLO1KCK/1wsTNEadng2myHqh5/eu6AKhjdWqLwAUR0Xy7PPAXQLHkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOMyXKbRQO3nxvIe/321pmj0lIYa2skXHDPZl19kveUgMGCF/T
	2wdWhqo1xDUds5jLdjjP6JX+7DK8m5E3kDo3gkgaLtmcxz0hIUAL7fiDviJX28hXEDB6U5WEztu
	DmEZWmLQN6wdeATEoexSvHWq50UJQ0ZA=
X-Gm-Gg: AZFdTZfCQfeuCsuw+OgFuoRnrJeyggpjScAf2B4X5Xll7oWWAxCEyOMZPpuQt84tEi6
	nvr6Hvif+bEc+ov9l0bpjBEgvfrBwv5c1Y3OfCv9abFFdUoFs4PPAVu3ooAqJdgJ93w8jVFT7UA
	kDQRRYo4kbyct3ZIB/U8rrzNrdPzNr14GJ9FaI0zo1MCAKdOBsK6JALisd/H+6WEZzxLtSZjSLF
	9O2xCNkhl5kfINjEfmGCnoSqeKQmVQQIL+aTLZ0IR9yz/CJopF2YyHrIYVIPY26OneyqwECHkxi
	EqwY7XYWkjBvS6xHjuWPF7PxqGZ9aLdj2gIsFeDhk9iGKxBd/+ATWdC7Dh7LFqlpIKEs7c/eYle
	iYlBWDA2pxKXgV5d7ZBUDBAHVUC1JXWf9nyAyPjQn2zVfL/GW0wVOaboT0WPv2T9JuvT+6LYS+z
	XY550+M/mVDrwESmabQJ8peYD7GDXWB+hK3mc+gr3JRmPpPQ==
X-Received: by 2002:a05:6402:c506:10b0:6cf:237:3a4a with SMTP id
 4fb4d7f45d1cf-6d30045f027mr8551406a12.36.1798648511783; Wed, 30 Dec 2026
 08:35:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230151106.6320-1-me@ciderboi.xyz> <20261230151106.6320-3-me@ciderboi.xyz>
In-Reply-To: <20261230151106.6320-3-me@ciderboi.xyz>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Thu, 31 Dec 2026 02:03:42 +0500
X-Gm-Features: Aa3M54oTehvyj0fBNaudO8zSC9i6lrgr7pxF1tAZL7eNZOP0pTLN9fxyOZIqzH0
Message-ID: <CADqcGBktyEiY1mE=6P8tRcSYo1eBFfQu3mwwmrVrNASiuMfFFw@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] platform/x86: hp-bioscfg: Handle plain ACPI
 strings in BIOS packages
To: Nitya Naman <me@ciderboi.xyz>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Use the wrapper for all package string fields

Too much in one patch. Split out the kstrtoint() leak fix, the
elem -> eloc guards and the ACPI_TYPE_STRING checks, each with its
own Fixes tag.

> + tmpstr = hp_convert_acpi_string(order_obj[elem].string.pointer,
> + order_obj[elem].string.length);

An empty string no longer fails here, so elements_size becomes 1 with
an empty element. Before, it went to exit_list. Keep the old behavior.

Muhammad
