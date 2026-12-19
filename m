Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797688292;
	b=VPNVCZ8y2sWSnLmZsChj0Kq9aM+kj19+0510wHEHp9zqXe4rj3l9OZj4uv8nU92GmaxY
	 JDkyaVMQpyepnwnkvts7GtMbR85nSNOywNZ1XeMkbiHKdce//o+wdzdwI6+iL7irccePN
	 SRqGKAsjx2WgVKGWoc4I/KBPJDPTP6MzcMMQcZwbGlrQ7avtpyzyceIKOvzkiOtsWCUTc
	 jVNJlEBmkE30pVQVkOaXxl9b3abfopx6CL9Ws0QxlAeOdyDY8+OrHNKwjb86mncb/7zzu
	 ac6bMYQpglOOvDjR9bN27Zx4swUyaIZNQwPIt4yyub1IEPNCUGgBdpGkhS/z92qEDgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
	b=F6NgMHKI4hW+SRNUswd1dHfChtxdeXfT8a5LtTNHLRUyAb7/WUEzYJFIY4FvKjEvuyo5
	 sQXTSrkSUXmIYKKzJyWf0zKTp6L/0JITSbu2s21qCGibbRAeGiMqZz/QrFqsT5u+QxV8E
	 3ANS2SI4FmSbLJ6Y9krl/BOZ6WF0wQN7Ox56QIUCTxA/rJ7rFu2igUja/bZyp5CNLC+vb
	 6FF7d73rvHaLGDztNBHCO10cgEtbTJXXF0CKBag9m5rEFes4ivBeA1BJi7zdVHv9hbzdB
	 TWUjy8laOz2vLRcNc6fPgG9Ex7BPZkLTOM2DrMD7PzN8bGmihzhzDlvGkoFGSlKtn2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XawlO2qX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF81606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF81606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XawlO2qX
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da62357acso2643264d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:51:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797688291; cv=none;
        d=google.com; s=arc-20260327;
        b=SPsqijufQQMNlAgs7PkI06VEvNNYrhok60iu3iqIQWhRkg+u9zLA75a0YCB4JZCQaq
         JE96UAXxHgP3awFFjJSQALdhlNkVkQnXrV69y/7ZX9PfmV9N+9yhqUMbvvNy+aKggjW4
         x1GMKG+AZ/ZtJLWc02PWsjchsd8BelJCFj5D4b6zm8Y0UCOfX1JShf8tS8QEHOFQWtFz
         dRoePAvtDTXQq1jEsMNzU4ZTkxzpLuxwNSgPo/0wHhqXoiM86QDO6jFQh1yrHFQYtyY8
         FkqsBNbaRfYuNAKmngpiD5XOsKj3ijOXHNjmkaNe28kvGFh2oft98gHw6UubdL9Jxo2W
         vJnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
        fh=niVqJ2d/etoAaRIyHuqRPtqc9AqqYkDvjV2fOPnwWIM=;
        b=IJSYPy548nz2sQ6FRN7A2BeFlm03Dxy0ntyn6TJ3vO+w1eHH+XeXFfBbZvfwLCBRte
         oRIbZlzZsxf4cLr/ne9p/XdRB//BWXEvEeasQWci4Hpna+uROyqISpKq8C0CyRbnROc0
         xDBZfc7+I+FKLBf8P8nLS1uYQyRgJ3PXbS+bRtXl4eN/AtSODcoYvVUBd3P1hgW/vMwa
         /EbkRE9vyimDvaUXp3wryv5Hyl/vlndNzmz5n36XIZWrhz3aU701kwjK6CS1WPwYCES6
         RWaP+8q0dg2zm7XulM1/CZU+e7J3pN4IpNE2LjkDK4CvMuWT8udjy3bpfz+U/Hxr6iOx
         XNmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797688291; x=1798293091; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
        b=XawlO2qXq5VOtU95SUbMVLOkLUHn6AvVEEv21HoGWy3eB0h9pj2frBR+5QkvQnMsVk
         /AS8DQLHVzSFXpxEV9ae2s628pgak5b70JhEDHtgD4zMWykIqT7Or5Du4XDpjvGjjsFe
         9+M/PnKAju1DTsmTMlTDAfQaS/Hq4L84DgwrzbXdNOngp7e/SRmAdaIf0X2ct7jg/L51
         lsQj6oZjk9s7UFS4SiDIFvHH3I5CEsmNnV7hQlj8Dvo4u4io5WZru1G//WTKQT5IXHfv
         kfeFwNxHULutjs4IVpx2wyTDGhDhQVYgoFvlpEexokgYp89HFjb3M8TTKiAUzazHORkN
         pFRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797688291; x=1798293091;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
        b=0ZDRBmt40lGJIepGE8tDSVLZsoalM1aej8kD9VSC6dUpnQv2k5D+QbiQRI00PR8yZY
         xUk+wFjXErSjPe74TzJhmbVzizbcjwf6Urhrac1Exd2AhuhdVGbm6Zto+UJEv+qnHoOI
         +FWjXhVqg14DHS4iQhRjZyPOc32IdxX4kgLQxKdhkVZVHjBf4Bd25vtUFkEElvwvmJpQ
         jvM3VtmFoPclc+NC36XcMuQ/a/LemPQmeDFH05fEgeZZFZXX1F0o8h+XQtNJ7nWZFtHs
         dV4h+xlUXcvmbDOy/JBoFbQSyUeYQhAri166CgxcTiJXjxnUG5uFKlPepFzMmV4q1pAk
         UHog==
X-Forwarded-Encrypted: i=1; AL+hErEQ5aNkR+NT7N68NDakE+QHq8/HCxT0Ked131jvbiG0k84QCKcw27w3Jsv8dcf9Ix5dpHFGKmJlmFMPqU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3ADmonZYi4RzgmFYhZTaP7xZSc/emWwMLFM6LVfLpEQuWwmns
	0Miy3nLBhV65oFtMP/eyxdatVltI1/o8e+IlGadbm+i+LEA7cfb5Sn8QK7wo1tW1Kyp6A652xse
	FzPOA4oCyJnfvKjFol+IZDL0kC0aRnAI=
X-Gm-Gg: AZFdTZe2FcoSJ5QTe2Lsmsny9Y6lrcJRHxzkiBsDkavfMUhdU3yFNzYLzliPhVVBJsY
	9wtt0WOCTvYkYVDmuB8icF4Cwc5ytJ844BgY1Ig5OdaCdlhu1ar0eRdikXkRdS4b+10qeMyHC2R
	c7TbXOU0vF9aZE3iXv8Kt7sp6l66UnyyZV/iha3qyFSYvQrXUjh9GDpDvZDtOqCKHYpUXSFUDgQ
	R+TnE5G9JHqEqGVXZhpNt/OClJxIij5EGi5HqUrmq8BIh1IkBtdmLcnrSItQ1Dd4T2kpy86oNjv
	lzBA3meWDd7TK5i+inNCwgAla3itm6C8FHCuIXUM2yo9KPIvhMTpiD0YWmkGpsI7Y6LejB6s8Pz
	JfCOHDIS/qPmoQUNJdLYM9F+NuZRBYCQBiIP9DmxGc6MGBNf55NHD+/s2vMps
X-Received: by 2002:a05:690e:b8e:b0:67c:cab:bd76 with SMTP id
 956f58d0204a3-681da8faa27mr578696d50.72.1797688290328; Sat, 19 Dec 2026
 05:51:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 22:51:19 +0900
X-Gm-Features: Aa3M54piMkOV2HzCUOwsNBC-ifYuXnpXIVbFMaUjTsgzjyL5u4XHpB2paSq4OwY
Message-ID: <CAKbEznu0o=ffG_0x=_zaf4LJpwHkSqoEzgJDcsU93fmTG2-yZQ@mail.gmail.com>
Subject: Re: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind paths
To: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matt Coster <opensource@mtcoster.net>, Sarah Walker <sarah.walker@imgtec.com>, 
	Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
	Jiwoo Kim <arpe1618@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

This series stands on its own: it does not depend on the asynchronous
VM_BIND series that will follow, and can be reviewed and merged
independently.

- The four map/unmap paths each order allocation, application and
  release in their own way, and the bugs this series fixes (three UAFs,
  the pvr_vm_unmap_all() hang, and others) all come from those
  differences.
- Patches 1-6 fix these bugs, and patch 7 routes every path through a
  single create -> apply -> fini sequence, so that the same kind of bug
  cannot come back.

The issues Sashiko reported all need only local changes and should not
affect the structure. So rather than sending v2 right away, I would
like to hear your thoughts first. Any feedback on the structure or the
direction is very welcome.

-- 
Thanks,
Gyeyoung
