Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382665;
	b=NLLAYtOBXnm6JPDluU36h0QiGFKfGtG14xlVZvawTuMkKW98dbmeueiapVzZyFeC9U9E
	 Dz0RG3kizeielnq9+FXC4QiZGsb6iNH9NRma7PiX+lpNLgkNeLbRBecsrrPL6mwNNElZO
	 jU0Z+aVUM3zHqIiENSWLebTEzDlFR6/HTEfI06NlWdwPF35B7YYiTtL0muGA7TnSp5UiS
	 UgipiHgb2uqzC9BIg0s6SVa4aGKey8eZ/cQY+jRRLwJ8Goow0RviJC+GNANAD1rH60cp1
	 RbkFrdQfD+PNh7uEFQJD0C3apJikExDoGl5KwEDVGFZXeWNprw5KPM/J/EHhqUjM7aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
	b=xd0M08JmOnB/DTisahQ/UzuVwPoxqPV+wd5c4ioYcGeMlUHMVHgoJrvPqmG7PgIURMbr
	 2ZCiC9qA9GPD/l/YhD3jmV4c5SWv4HhWM56+juFuzCnUhkZW+1OYup+CP4k9/6iMOvvk7
	 WJlww+UPMSL3fZfzawRJ4FdT9x55YW0tnCGV2Qvc7CF5LXyeBYIk4szMM3QhFPN1XdzyJ
	 uaTG/xiWB7QPofroZ3itoFtwQ3kXE099vYr5hPPE7KyAyKoXidtkVWzst3Iisrz0R9/5Q
	 xTDn/nQNq+LEV++zBqSzM1b0e/ZSpuCF8bxMGCllDvfCORt4mOe0vyFnnXG4fkZe4ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPInsHXX;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06B8606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06B8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPInsHXX
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0481b35c9so8479625ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382664; x=1797987464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
        b=CPInsHXXv6YPo8pRe9FDsQeIGFJ2JMQbQ1Uo4swhIXRd6Vg07Vm5j4USgY6at06hTk
         cBwQC7ITQ2awMKFwQC45heEVugibMjfeUvWEmtQnKvIEys+5NTNH+kw6e61momBWbhey
         eTsN5H3sVIENjSiZf+aCrMgBsTOMnefIxu/hZ1GbpNxokuhCRaG7AcMEI2QSZ2DJNzxP
         jUy/JNHWIKMhFj7Fcu5ZESWliYIGkMMUSaS+uvDyFufIJP10L5Avb53b3HBrvJwhkwcz
         PjddLQptE1G2dJQO/eu/NLi7DD9SO8srVWN8Nq2DJS7Hp97/PWNKopEQG5g1RXOFya8c
         SDUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382664; x=1797987464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
        b=ZXvhaOY2TPehpsgFNc3J4c6nwZQshVE3oaJvjDKIz8iFXjbozNEYW8AUZxd0woyX5l
         SQVaD5b69hazs2hl3220r/3ooTXwWejHo35DY9eKps/wEzT761viD4NcVqYpO/1FU6xg
         Y/VQdnqUGrSkdyGlssxoKo374KrU0ueFSsvEGrM49zSg5DvgnIyAs8bfi1atVK6TY5pd
         UKlCXhn5EVzGqjxtUbt6T1s41BhX97n4+d7+GCRwJQO8Y/xMND5JXiozzvBy241xLn1G
         0Amj6u4Nta1L4nkTAC5sM+5Aq3X8Y7d8i1I3z8LuQEzrZ+k/gdQyfPbnJ7PfzOLZB1TM
         6xtA==
X-Forwarded-Encrypted: i=1; AL+hErEhFUAjORlPWJ7Huo3tplDOyYsH1hP3x8Zu1ieCadrQQnnBC7eyiZCTXJVTUwu//A5ZmqSiIj9HsBX8RDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpyo6ExCg3Y26M9ycL0LxtgfsX/XjndZ14J1tm6i0KYFID4EpX
	JeKmp53zrEavHXgsQwHtGiNC/OQ6127Hb6mOijnxDS0+R5iLnU222Oyh
X-Gm-Gg: AZFdTZcYWcMFgoj1C7/V7+hswsbnSOPPFtjnvVDCoal1128qDzPH+7Cl6IVZrnPMZzK
	PmBE2jFVxUvd/flIhuaJRzGwSEorW+zqF3O6jKKm/A1afN8MFyN23wPBM7z5Uj2+wIKi8H6VUPS
	C7FzUHqco/kfJIpkOGKckVYXk9nE5K1EmRPcfW6bnv1jFBA2w0HxyJ3Y5RHrlGsWGwoGWWF0bsk
	L1A3vneKYK2sIpSfObr/Zu8HloSp8Vaj4hHbJdNueY2r/I/s1aM7PAhJcpFizuyDQIVFhRhCEwF
	uG53Lksrj8v1IrMChwJwDZ2dRsayFrRWlu6VzQeLzylamcwCo9qqWNzzj3wfDWAwehqKH/5mwfp
	ozqvoiMlaUbX8MZiU3KFb9rpHJqIIFmLBRetpEwljMHvT3CVGNtrLLoOH8bXLLFg/hoPsB/Y6Q6
	6M/HywjmLsnan/B6bkp+fDsp2UxJiknXfzQF17WIAmP9tT8rnDRo0zJ2bWaPLnZdkVyXHnkCHuE
	a9tVm0Wz4SpweT/eJnCV0ixFwUXZcsJb73GUOz0gWD4Zb9j3X4EtEmEhqulRLZjUx+K7dvMIkJ0
	yb6+jgbsN0glmFangu4jK7OkqvmOmhDSUWbdBKkd
X-Received: by 2002:a17:902:d490:b0:2f1:5c05:f967 with SMTP id d9443c01a7336-2f51f2d2961mr8084355ad.54.1797382663935;
        Tue, 15 Dec 2026 16:57:43 -0800 (PST)
Received: from fedora ([203.211.104.27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm26673365ad.45.2026.12.15.16.57.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:57:43 -0800 (PST)
From: Adam Reeve <adreeve@gmail.com>
To: zijun.hu@oss.qualcomm.com
Cc: kessmeier@t-online.de,
	kiran.k@intel.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	luiz.dentz@gmail.com,
	luiz.von.dentz@intel.com,
	marcel@holtmann.org,
	marton@martontoth.dev,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	thomas.zeitlhofer+lkml@ze-it.at,
	zijun_hu@icloud.com
Subject: Re: [PATCH v2 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
Date: Wed, 16 Dec 2026 13:57:17 +1300
Message-ID: <20261216005717.114512-1-adreeve@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213-fix_hfp-v2-2-2c796cdbe391@oss.qualcomm.com>
References: <20261213-fix_hfp-v2-2-2c796cdbe391@oss.qualcomm.com>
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

Hi Zijun,

On Sun, 13 Dec 2026, Zijun Hu wrote:
> Broken HFP over HCI data path is reported for the Intel btusb
> controllers with the VID:PID below:
>
>   8087:0aa7
>   8087:0a2b

Could you please also set BTUSB_BROKEN_HCI_TU_SIZE for 8087:0a2a
(Intel Wireless 7265)? I see the same regression with this controller.

My headphones are Sony WH-1000XM5, and I have the same firmware as
Marton's 8087:0aa7:

  hci0: Legacy ROM 2.x revision 5.0 build 25 week 20 2015
  hci0: Intel Bluetooth firmware file: intel/ibt-hw-37.8.10-fw-22.50.19.14.f.bseq

With kernel 7.3.6 the controller accepts the Enhanced Setup Synchronous
Connection request with Input and Output Transport Unit Size set to 1.
With kernels 7.3.7 and 7.3.8 I see an "Invalid HCI Command Parameters"
error.

There are more details, including btmon traces, in this bug report:
https://bugzilla.redhat.com/show_bug.cgi?id=2596766

Thanks,
Adam Reeve
