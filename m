Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070880;
	b=eOEK+FPjhlZot+IG1zTbAXt5JBympuZGWVg6oTs3Xzpzpea/rZjzyjw7TfcI5HPVW0T5
	 9w/I5lZCMsVxcEjVZw3zuJ1JoXnFNVI36Zv/ptqwUv4KcEoYjHl3vX2k2+ftt8rAKe+Xa
	 9r3vQHzbYLyMpDhCh3/usKZDaP7t7jSgIUVmqFOS/cWoRugSk5jbRWyBoIYGZHhrSKPYl
	 pBWZmt3Pr+uo6A7zGK0YUhpbyyWbLNk84S7WcgkIy9+NUZPp5aLEYIPIHbgm1anKtsPlG
	 gUP4BeqH4/Zn5zHow4x07mwuvxuS60lq0w6BesiWdoo4kTf7PjzNdQquMD3YBfmONZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1iI51vizulLNDkzKrNKl5pCrSUXm0QZ/XY3jMOP5JGU=;
	b=Ed7Jf+vI/qAc0kl8RsKpholkOJBN14tZ+GKFIPw/71iQSKZFcLbHEmkdXnwBBXlWOTNz
	 szkNbJeeqwdpz1j88G+4GcYJi9AgedRh1hayFQWijYyebLnFaegEOJDlvFEsL9IwsTPGu
	 1Q7V8sEwMzJ/izqdD9w2Mq1vDvZDeYbjfU0gngXlv1LRkVph8d3TU9T8Xal1cum+SYxdt
	 snaTyGcGtR57txutgSE7b7UlmB6acXQ2j8fMWbmx1d0f/gpSlk00YjIUtlkFSIowE5LI+
	 U7zt8f4yp4iLRyY5EsRmVH8IY/NuUM/4eYqbjBpN038AKNUYx1/6uSDyauYl7ZPzbkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tB7KWI/b";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A62D606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A62D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tB7KWI/b
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f717c964faso20407235ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798070879; x=1798675679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1iI51vizulLNDkzKrNKl5pCrSUXm0QZ/XY3jMOP5JGU=;
        b=tB7KWI/bzbD2Ljp1uVa7lCVkLmop7K4UJNFJXzE/sdHa9Af48MKzWBEgpT0QZr1+7S
         jw2x4PJ46C3sAnjUMtXAlhSrMKF2Bw3nIJ/Hu1Y4yHEF08engUya8chuJPb+p0Hs7UWQ
         F9BlSpbVH78T2gTkw4wwZqZXDGQ5dX2D9Pu1oRC8wC0iQ42SdyWDn/r59lp6ohn1d9Wn
         IP9cItsn9mc4lQLCYZF06O2CgQvBdQmLqdvZASn8aSCD1GtVhHkes3YYQNfAPLgE+/jj
         9lBKxoI7TTQFRJl3rjw7xe2gaFIL87qX9LMBERP+fFz7H03pNy2xzhSNPsxe3dO5d6Gj
         FEAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070879; x=1798675679;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1iI51vizulLNDkzKrNKl5pCrSUXm0QZ/XY3jMOP5JGU=;
        b=t/oG9MC9a9cdEqpafNGQMnuQXDIM0c0YpJjRZk4J4APbNRQRrYmi8lmAr9zQ5AjbSK
         MV+5F1efiPtGF/87HJkWAz+SKEAeX1t8ErKJBZjC4sqCxQOy2/V5z5Rq2OUIXELfYAog
         pURaBo1gAo4HXiHh2DAZ8BNnzPMxz+ET+Srj4agF/Y6nmYLN9D1MxHO7V0PaebQgrxgT
         /qWR17bOquufqKhGGfuNEZnRplLe6NZ6OJ02Chz3u1E4t9EB6W62NxVdLG0ivUpvmhnH
         5IxXbu5Kj+GHKCv2D3/737K/PqwRGMJacER8SwSrkeEeQb2LvkKlIXwfJwgMB7AeE9w9
         kYHA==
X-Forwarded-Encrypted: i=1; AL+hErHB+7E7v3z6D4pJNE/kTiv6NEC93t46KZhw9e6KuhRHfTpPmXskdQ3UZdhHmUBR2k0VhyIZjff4VY2ZU7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS9z6zHM2a/Rmmbz61RbFPMhv1GEQyekloRpYARMg3e3bHI8Ql
	a08Bh3k+8MVNU3zQ3Mmyvsc3kBeXI0El0eDnpSCYkeu05eGJtNZEEzSj
X-Gm-Gg: AZFdTZdlC8Kk/N3NJ+q49nbdlk+3bBQHX50jdUaWOwiiDT74ICS5lqZ6VuXGAjsFW6o
	uMVDqQWSMbpnR42bOoUk0wEyDwAvN59IB2kXAiEX3mCQ+HJgNZS3mKT8bpcrE4jxJMPLAMGjPa1
	RmtyoVcgCHcS3wIrUwXEMM2nW1ID6qpLX2LP18cvQZpqTtbF3RE2thXq/p0D0L8bfJ3XznaDnLX
	VbrVapKW1nr8lzURd4j3FUtjmlUM5W3lIqMpgZ8pZSUeSOjDpXEiXePJWcZASr4KnW7Yd3lstrE
	zcnfA+w6QlYF/DLsySzWxSF29r+3WFIqD49araGz70ifXkZEgfIdGNW2fmlPqnRlr4JPD16gHha
	NqRPREJGa05YWBSrGR3RCNzMk+P/u36Ir38iXg9zrW3V9B1cCz9iMNnL+4Z7drlnbg8bzlmA6RG
	bppouzS10dXCndHN3EgNrl/xHilW4DXM0ZI3ZK1Vo7H3etmWjSvEBJgb9uRbnRa7QHT8moyJSQx
	JAz0KwRFlgBNB8xoV9nZwejqE585EImO8G0U1v2Imcw234K4ppvhEGMOPRYWgsxdodLNtCoICrE
	UTDKPgzPDD4r9Z2qBTWuTtQu9b1YlRFJCQs8BaehoLpktaG5ICVnY2b29Wk2OQ0CzdGJ3iyB/m0
	6X6Qgnn/SEz8dVip9
X-Received: by 2002:a17:90b:39af:b0:3bb:7669:2256 with SMTP id 98e67ed59e1d1-3bbbb7dc1eemr5301403a91.52.1798070878896;
        Wed, 23 Dec 2026 16:07:58 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:c31e:bd72:69c5:c218:6f41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm25352348a91.12.2026.12.23.16.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:07:58 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Rong Zhang <i@rong.moe>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Antheas Kapenekakis <lkml@antheas.dev>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
Date: Thu, 24 Dec 2026 05:37:39 +0530
Message-ID: <20261224000739.19686-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Vladyslav,

On Thu, 2026-12-24 at 00:40 +0100, Vladyslav Karpenko wrote in the RFC
thread [1]:
> Keeping reporting limits separate from manual-control
> constraints (or gating tunability on Fan Test Data / module parameters)
> avoids that.

Ack.

> I have a local
> v3 of Full Speed with Rong's style fix and small documentation
> clarifications (smoke-tested on the 82XW); I can send it over if useful
> for your series. When you fold the patch in, please keep the AI
> assistance note from below the "---" line.

Ack, please send it when ready.

> Happy to test your series on the 82XW whenever it is ready.

Ack, thanks.

For v3 I would change the last sentence of the commit message.

On Fri, 2026-12-18 at 14:10 +0100, Vladyslav Karpenko wrote:
> Do not gate writes on the GameZone thermal mode: the
> HWMON interface does not depend on lenovo-wmi-gamezone, and GameZone
> still reports custom on battery.

I think both reasons have a problem which you could fix now:

- The fan curve will ask lenovo-wmi-gamezone for the thermal mode, to
  return -EBUSY outside custom. So the HWMON interface will depend on it.
- On battery, only GetSmartFanMode still says custom. GetThermalMode
  (method 55) says balanced on my laptop. So somebody could ask why we
  don't use that one to gate the writes.

Your own test is a better reason: you wrote 0 in balanced, and it worked
after switching to custom, without another write. So something like this
would work:

  Do not gate writes on the thermal mode: the EC retains the switch
  across profile changes, so a value written in another profile takes
  effect once custom is active on AC power.

I hope it is good?

I tested your v2 with Rong's 2 changes on my LOQ 15IRX10, in custom and
balanced on AC power. In custom, writing 0 took the fans from 1100/1400
to 3400/3700 RPM in 25 s and they were still going up. In balanced
nothing happened, but when I switched to custom after that, the fans
went up without another write, same as on your laptop.

I also have 2 questions about the code:

1. If a fan is tunable, the switch is hidden without reading it. When it
   is still on, for example from another tool, pwm1_enable reads 2 and
   the driver never turns it off. Did you leave this out on purpose? I
   think a dev_warn() at bind would be enough.

2. On the Legion Go S (QCCN17WW), writing 2 also sets an EC bit called
   CMFT, no matter which thermal mode is active. In the DSDT, only 2
   other places set it: Fan_Set_Table, and _Q27 when it changes the mode
   to custom. So maybe the EC starts using the custom table in another
   mode after that. Derek, do you know what this bit does?

Could you also upload the DSDT and SSDT tables of your LZCN45WW? I only
have LZCN32WW, which is older. There is an "Add a machine" form here:

  https://github.com/Punnay299/lenovo-fans/issues/new/choose

Please don't upload the full ACPI dump, the MSDM table can have your
Windows key in it. You can also send the tables to me off-list.

[1] https://lore.kernel.org/all/20261223234024.1422864-1-karpenkovladyslav227@gmail.com/

Thanks,
Punnay
