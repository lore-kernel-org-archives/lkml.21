Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798269307;
	b=f2wu8jVk8x6MR+HDAwalCiEd254eqLuKCdu5k0PB4ZQyi1rLhXtY2KDYJmQ0CnVZYH3V
	 7z//S8ER9ZNO7iNM0N2WtTyRZClnQiwX1V378MjB/pdSo5wmrc8yVi/x8w1VraJBboYNq
	 BFY2wt60D+ReubVsEiMUCv/YmsZ9PohrV64QgVghwiFwFDSRnjusZRFJsEl3Pxvgr6QLG
	 PhIK6kUvqwLRWec6zZLzmG5kp6VzkJnvb0kFjQ813+ZwYNVYi9XbsL4iwRAebcVO8eTjP
	 p4x4ncd8Ds9YQ78zGa1Cr6H7GH+O+k10+9ixsOB3f12DquoYG3hwvBQDqZrezCUHA1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
	b=YvmlHP9xwQ6F01JoZeldi1kVgx5kiFpYQep9BVlC2llumQkq6DFjAs3zypGu/C7tkQIL
	 WBPYyNxNsgHYVp/hEYfh8e+JJdv/LpP8yhVkWtly4ayQbKL69peExuGYPB0UwTUr7+fCX
	 iyllXp7efjGE3miyrTrbdAjbWFP2xCKXhXpYuE6MAym0tPfgsaaP7auXYCiVmttdtf9tA
	 OnM+BOZbE0DB5T1Wo85Vati+xZP2P+XTnuYjizM7Zer2guZefO0nRZkMJ8PHdcQ+lNOPr
	 HSryOarQNiLkvuN4vlOWtGpuywvS/+90jk0h/BnBD0x+CKtvIx03X+XQ3PWlS+w1Utg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrlu0pnO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AB4606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrlu0pnO
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-731aea7597eso3223588eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:15:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798269306; cv=none;
        d=google.com; s=arc-20260327;
        b=f6Gdt8/1knyVDFVkL4L5+oJ6xDJFDPqhP3Buj+T+i6m46fb4WMO7i931z91DijjvrW
         TQJHNghk14rmTU3cmB4h6DAIhLQ0/iCJocNMCTKivHhzwMFBKIfmacOrl2cso2cuu92G
         goERTVaTv6/Eo/PeszAjCNAmMj0Vin3nWnI2MB8bvk200SjR06WoXNZJ2aP6siy/31GJ
         G40kLytxJTONSNV0T2Kcm8rBvWO4KFUr9jcgIoLsvna5lt8ZHdD3M1moV/oL+cPfRcrH
         ycv2uNB6moQvFiwc8WIsaJAkm32iS7qHmFka8KD3nVAlwmLIUHlrIYFbTpgjnjEhjVyT
         851A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
        fh=elx5r+en1z3OWA2NUkW5PqAwjFeB4WK2GPvv4Q4Bw8w=;
        b=B5+o8427jYGxTTtLgQ0ZzAdp7cSpNjZE2rg9WGR8eJgyLW0qmfrSCMFX4aR8p/uk7d
         EpfHhbq8IjmNBMy2gFz0o4Rx4WnIAYIeBifhJIlbWMVV9HWvrcFMirpB8W9s6ES6n4hO
         ZRf8u3mWM3/ibu+K4toHyAVBlT72g9QpVA75fDM5uUb5IT8xAGmTfZsv3ayJnFeHQ8IM
         O1r0teOVdGDnvtbYCYksALCibnrdejk1YSXzD6TlM2yLfl6maPW9ALgxk9F3hY07R7VF
         fUGS7GFaKWs4dqDz36j4kRWb/8rbBkG7L+a74VegJqlY3FEkGbX/NwwLCIoBdrBNYgYu
         ge9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269306; x=1798874106; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
        b=zrlu0pnO3gjKD6gCcTLsDtFEJiVXgWpguXsKGAZZLJpV3dlZHUowefEZL27KySIvFi
         M/cC4m6gNmLaoYMrX3VyEKu0qGivpx1I3sq5LikRGih8zt/5S7r7QDXCsQtLZep5XQ7Q
         XVZ5yFb2qrHHpveNtieFVFSKNfKTzV3xyundTQgFZ4I4eaNUhHbtJQvcIyxPFqPcK1TT
         WoZKrPOYwKFy/xenTTQzZrMEnqbN82K+egXWQ/+xNONHZkX+0TeWPb2fVYbmFyuYQryh
         7g28ZZGONMQg5SM+VD6O4aicgh9A/FUYpQHs2DeTTSron/BGV8X92hN1uouf/x70rNlI
         aV+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269306; x=1798874106;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
        b=0y3Wxow8qJ/xoYE7OPPKiX7C0/MlO7u/q2cL1d/xNJyqr441kq6E8ddZ+Qk9y2xMmu
         DKDE4lLaye0irUBmqPhsm/anMym/T878htD06hnpniewRMWw1mGKChX5LvLuhHkj3Wl0
         jeL8f/OZfW6YsUVghfjcwx4DxDljF3lHaYygNRY1AyL5iWncxnfIuUxfwzAHtNgtKYyI
         YQNDR1Q103axTycm1UcxF1Fo9b1CDiSw4LloYfXs7kMwkyWk6VPUUoaqp0pLr3AscADy
         XVwayUK8zZUPyyc7YkPnLT5au1ngh+6BOoIHnZ00IWb+XXwGTRwHGi0DHb9AgvCCCXoP
         BI/Q==
X-Forwarded-Encrypted: i=1; AL+hErFOOZwkx90iNoYZXRyhExE5VNbtd0HGuZMQ4T2rCVvPHfbNeII96uOJJKlHx0M1CYajkH1PcxDS9xkKcXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb/GvEHPXWlh0xZrq3VQeqQyEXGKgqsOGZOxKHHglXbbh4ROnV
	TUG5mJYRmcB3DhwVFBbVTqla9XEhnYv0HLEeYajY5Tv6HMYUh8z1BniZekqW9kFXfXXGbPfbw+z
	UlSbV0ZdeznCFleuTrsziNyauH8aFOjw=
X-Gm-Gg: AZFdTZdPheoXVv+l7D+jUvXP4lEcaQiYL3Elq5D6jlMRH1Uex1JKzNmvqRM1tS29ej2
	K/ET7r+ZrDNXtRFS7ijWyFFOKRuktATL+BwQFcOCb6oAjWqjg9SeadVG73EZ+Z9eHQxaJZHjUwA
	bfVb7HNdrB2gxkhiLRg8LWOc30OSk11595hh2HPrWBlrmrqpIJkTJc+y2I9cJSDAbw6WxWcsY5t
	kFq/phVS4OgcA2+FRm4dEHqcNn3RFb2XblnqN8LAnvFoWnEzRS0guO/MN7wAL2+hOzMkoOffb+v
	7lLcNTaAE9hfXx1IHJU6oTIRLMl90LjLJ3A3jafExDM4CnXjh+fHG4Wopicklg5SvhOwlaVgNmt
	OeHzYAtqKiWSoo7kiEY//Ov/FLiM1S9QKIdROt/WRj2WYvHOZHj9XI6Srcz4=
X-Received: by 2002:a05:6820:6ae5:b0:71a:d8d7:91aa with SMTP id
 006d021491bc7-73ac40fa2b6mr7784926eaf.17.1798269306475; Fri, 25 Dec 2026
 23:15:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Carlos Caiza <ccelc7@gmail.com>
Date: Sat, 26 Dec 2026 02:14:55 -0500
X-Gm-Features: Aa3M54pcCDB6EaJq3t-maCXFg128x8vm9ApLYXi9cBkiBShcMPHZSPOBYoiO9Pw
Message-ID: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com>
Subject: [REGRESSION] mtd: spi-nor: 5 s stall on every s2idle resume since v7.2
To: Miquel Raynal <miquel.raynal@bootlin.com>, Michael Walle <mwalle@kernel.org>
Cc: Pratyush Yadav <pratyush@kernel.org>, Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
	Mika Westerberg <westeri@kernel.org>, linux-mtd@lists.infradead.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Since v7.2, my laptop freezes for 5 seconds on every resume from s2idle.

The cause is b7b63475903c ("mtd: spi-nor: Create a local SR cache"). It
reads the status register in spi_nor_init(), which also runs on resume.
By then the driver can't reach the Intel SPI controller: soon after boot,
the firmware moves BAR 0 back to its own address (0xfe010000), while the
driver keeps using the one the kernel assigned (0x4f800000). The driver
reads all ones, takes that for a cycle in progress, and waits for the 5 s
INTEL_SPI_TIMEOUT.

BAR 0 moves on v7.1 too, but v7.1 didn't read the flash on resume. The
move itself looks like a firmware bug, so that would be a separate report
for the firmware provider. Also, I could only test this laptop, so I
don't know how many other machines are affected.

#regzbot introduced: b7b63475903c

Tested on mainline kernels.

    Stalls:
      7.4
      7.2-rc7
      7.1 with spi-nor as of b7b63475903c

    Doesn't stall:
      7.1
      7.1 with spi-nor as of the commit just before b7b63475903c
      7.4 with the read moved to spi_nor_scan()

A plain revert isn't possible on v7.4, because later code uses the cache.

The read move could be a fix, if the cache doesn't need a refresh on
resume.

Hardware: HP 250 G8 (board 881D, BIOS F.71), Core i5-1135G7, SPI
controller 8086:a0a4, XM25QH128A flash. Running Arch Linux.

As a disclaimer, claude helped with the diagnosis and report.

I can send dmesg, .config, traces or the change I tested, and I'm happy
to test patches.

Best Regards,
Carlos
