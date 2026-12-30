Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624148;
	b=gfbdH85Ya16jJWt8hjG5FGXSnMOsrvMfusigBOuSJw8qmCLM5ebsXcj+yj4Bs8oVhZtk
	 sf8GOcbaFDtgHuKflVJQ9VsgapM5f3iLmL3rBMlTfEVc/Ax373ipnuV6GMTfaV9dKW8TH
	 we/9iLgy3M/Roekj2afdeawLFy1oJYmqO7A7rIczLmc8gI013yBJolud45DqrpEEyqEdc
	 1dy7+3Aj3cXKOZh8uw5KxKGYi6cgty7jpQ8kMocEafY7wVZoDALQyafKHy/xUvNETSpmx
	 lbFDwNQfIQQk1CDSDnuCd1lfHPHXwUS5wC5PAtsmSu7LGFQAXByGy+dJAgtzDPeBqLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nLHRivMDRyvUT9rmTo0k/FdM9Ygm1AejiKyavQkdhiQ=;
	b=Ij/n9iDN9VRlA/pqlnuHdbFEBtXrfLeq8tecoDbnAnw3DLwPQCn7wcUqWvndI0DHDPDg
	 3QBXU5DW7zUUCtN9ki6E0s4IWFjzwhEhMo+3vgaS9egoRjpcoZQloQNblLYHNJyDT164F
	 4JuHunnyL+NENfmBWz5suEomGpQwouXqUa5W5GWNKLCxDa45IxUeqN6yAQge+PfBfsVOO
	 6R6PxyK00STYtxfosBCGR3Ipy0TR2NyuNbfE1zpi7O4K7U+Szoy4SzXmh4aupuWywgcjk
	 T4slGQHyGTRjglIDJJnDRHf3rQ7amdGwYq2HBG+kkHsNPLvhDp1TPaI77ZDqRRneNuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9O6iM3P;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B95F606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B95F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9O6iM3P
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so13200049eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624147; x=1799228947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLHRivMDRyvUT9rmTo0k/FdM9Ygm1AejiKyavQkdhiQ=;
        b=q9O6iM3PDsBSpg3dTrOXEYyehb+5bruo757EHCEK/WRHEGeSqgDlyiet2TqapQkcNo
         xpYJAB0VQxYz9vJGwv1dxXVfVpfTP6d1WxZbUvNPCyiK6Qw/++C/oMylbrG2kO8JR89+
         id2YwdYNIwv/8h28/VHcbqyGicc32RzViZMWMUjmoPDLZgD0WiYg5QCOi9orGqOaYfO/
         3vfai+IJA5Y0VtIDhMgyHjoO3gxJQBb9XFS0OAuTKJDgXc7sv81CPi4oNZlW/KyG7k0P
         2uLG5BO1BfiTplojIghvcSnyGo/MwgPjqJbx6HyUDIWfZeKTPeITYuyV+yziSBmNY8s/
         jD7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624147; x=1799228947;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLHRivMDRyvUT9rmTo0k/FdM9Ygm1AejiKyavQkdhiQ=;
        b=J65WE+F3YQUwHImm7aZeKe/Hkds8Hg1c0pcDMsk3hX62KT/nqXU9p0mLggXuJQIVZQ
         pOtJ+aWB097gHsKqQF55AD1zgZ02ajDW6Pa90UI/z+aV3nMk+uJMIY8vdEFtVLuLrHzi
         TdBpnc5auBZger0YIxIv6H/e6Ernb6PeEJW+thvbX0IUO12mwAqMZ+iTVDoh3pXii3np
         YCGLHUZAMHUh5krwbgHiTrwZyeHcfy1C5932eBFsVlV+tJeHKnDfK7k461WGwSxXb0Dp
         T1IQZC2lN/RC5DyqddFMXjBWuGLrCL6bEkbzMJF868l2GqbgJxnBTWFTZfv7GiRwCncp
         vaDQ==
X-Forwarded-Encrypted: i=1; AL+hErEeNR2bKa+RZQ5BuxLs6LOjceR8MyQFXGKYuAudDfG5fCNHWmS03UCDFkriKXkiUcj3e0vAb4B1rXvHbvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4fjx7/V5bWMM5I0t3EazkQbCNaBzhlIa9yjBLKAlKQU66FcRB
	LvgEI3M10u+C+I0luNuHf9ZYepnIXRPO+BWlbRVPHzApia+TGPAUxc2c
X-Gm-Gg: AZFdTZet744r1HQxgS+idkRTJ4Hc199wZ0emKVdS9tpskpkaPxm8PZKeL6d+raUnk5p
	bwCHmUwS5OEED5AMyY7cUM5KHSjNH5BDKz7qcVaqPxVj83pxY6szoIna5jIlvo3P5Tp/sWvw2Wp
	XWbxjJmGHTLV7rHN8qIiCHsKW9CGic5NFyvc51vjqzd67CkRRsNEmPn4CRXk9N1T7Ap56bD0VEi
	hJAI7sK9rKpzoUVoGCb0yguo4zzM8GhTBfmTHKnFPaCpBKS759jB1OR4hNUKpFbWUJFp9B8VDfj
	+2JBYbopVBZKe4HlgWTgDz7JOqCbb0BeRr/nu/uCW3BVIiwU+hL/xZC55m3Dglr+KsSb9UyRvhQ
	NWCmW8MlkfWbchodzgdMYRcbxSSuFJXIeFJ6ewMTGmsjzLLU9SkIlcZgy0gzeHV+FNLD6HAjSSF
	NXG1ZgA/tVhVW98cyOy19BtpVIgPP/zviIcYNnnMKFSZTdd0Y1j7ph+JDrow6Nx0VRXm767Qwzf
	8MnSeHJiHSW0H1TacSj3Bkj5sD011m7lf0QX/gdJJPYAaNVSbp2904xlhYeV8X1YU6R8i50hAu1
	OvOj9EEukiW5PMZ+vKEOebz0nXzIsLGlTxfRmCqf7VWROLtWY287hDGNk1I/Gf3qhR776X+sZRY
	6ZSmSb3EZV1ohD9VDzyRLI2/1WY3LGO+gezTTSYJ4CLYUANY1T4v2nbEOjqtatzCL835c9x5Ly/
	07iLCpUtAuYp7VLyxUKUk=
X-Received: by 2002:a05:7300:80d5:b0:386:548e:e533 with SMTP id 5a478bee46e88-38b278b7c7emr36143857eec.18.1798624147085;
        Wed, 30 Dec 2026 01:49:07 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:06 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] iio: imu: kmx61: fix runtime PM deadlock and reference leaks
Date: Wed, 30 Dec 2026 06:48:53 -0300
Message-ID: <20261230094856.66025-1-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Patch 1 fixes a deadlock between runtime suspend and resume. Patch 2 fixes
the event enable race Maxwell sent a fix for in May [1]. Patch 3 fixes the
reference leak Jonathan suspected while reviewing it.

As asked in that thread, this was tested with emulation, as I do not have
the hardware. The driver from mainline was run in QEMU on a v7.4 kernel,
with the new default_trigger assignment replaced by its v7.4 equivalent,
on top of an emulated SMBus that takes 300 us per transfer, and with a
simulated interrupt. The autosuspend delay was lowered to 10 ms to hit the
window in patch 1 often.

                                         before      after
  deadlock, reading accel and magn       4/4 boots   0/4 boots
  leaked references, racing enables      100/100     0/100
  usage count left after event and
  any-motion trigger, all four orders    1           0

With patch 1 applied, each of the 4 boots completed 1200 reads and the
device suspended at the end. Without it they hang on the second read:

  task init:
    rpm_resume
    __pm_runtime_resume
    kmx61_set_power_state
    kmx61_read_raw                 <- holds data->lock

  workqueue pm, pm_runtime_work:
    mutex_lock_nested              <- waits for data->lock
    kmx61_runtime_suspend
    rpm_suspend

The same race and leak in kxcjk-1013 and bmg160 are handled separately,
the leak in [2].

[1] https://lore.kernel.org/r/20260513013638.147606-1-m32285159@gmail.com
[2] https://lore.kernel.org/r/20261230092615.60433-1-grondon@gmail.com

Gabriel Rondon (3):
  iio: imu: kmx61: fix deadlock between runtime suspend and resume
  iio: imu: kmx61: take the lock before checking ev_enable_state
  iio: imu: kmx61: fix runtime PM leak when event and trigger overlap

 drivers/iio/imu/kmx61.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

-- 
2.56.1

