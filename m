Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595460;
	b=4xMHAWqFSs/EMi9Xj4WQhiyJNDXeZFoRAbnkoDYI/CVav+lo1lqiwWZxzTrkxYjB1hWA
	 j/s4oqz2RKYRslT8+gy2sT+6G+B7VS4lCnxztiK2aNjZ1CllhUAMuhbg1i5cG2ICBkhgb
	 fC6g42MOc2UnniHdcBlgr6aPvKjCTVaXs8xF5G4T4NrR6RM4TvkdlI3QyEXHK4uGJ5l1U
	 7t5kTQdbzNySry09sZImi3CtAwlhMJCZ7KLtt+yI91/c89l07BTw1tUlQIxQAwpR0tCSU
	 qkziC7wagI0u3EZJOIt2rvDwz6ZI7eDyzKNbco1mMMKkSwLXyiWACCx1cGsp/f1RwEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
	b=wfFvdfPu7Iw8CpEouP9YY8jzUnRY15ori38VxYpS6qcupKyrsTxUBZGEiO60XRKCRgK2
	 5PhMi0b3Pur+qxJCipEbcf05U675AMPYkdxOisF47mNE82xHIBxAe3N18Wj4H+ane1dMM
	 eE696UwmnVBFH61F4rRzWXERfqGh6kTcM44t6+02rAazVMh5AOw2vbC97yYr+tjVDo6aW
	 Tery9sxeuSYoS0ML2AOo7h0ayLo/v0zdia9dTkESpZWTdZcPYTiy/BHW75kOp8sl8cGZs
	 JWp+xr6Gp6YxAx7SEJMz/zTJ0YAsyiP9i7nIbyqDu1yFmAtzlvqCeexN8ZKXyglkXEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lNzjAKGt;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A41606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A41606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lNzjAKGt
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b536ef1456so4148517b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595458; x=1797200258; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
        b=lNzjAKGto25XNWn8qIyR2RzVMS22MZJLDr+2qbZAbnegxgrE06ZEzIFz8i8PgqpZ0Q
         jR8PctAoR3OfYMkrzqUfjhic9Z7H8chhFuaeWh/Rz+zLlzeoAVtJ48J6MOS1wXY0Mpvc
         XpiqUcQ/Kr/YtBOsXjMV5WvFlgirNJB474lHk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595458; x=1797200258;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
        b=0WAPhCqVb3gQWbzPEb4b7QAhaD55KzaR7Mr0HIMUE6X7Stcm+a7xcl8tnO90ei9PrX
         ChKnGgN9yZzhI+JZMO0tJRSUCD0uB2JC4WHZAk5LnyRPFmR5VtPxKLCM5zF2x65wai28
         Jm1yncod6x3ZUY0lyLeCUwTSZc9K5yzLsfVvP058KNREa7o2JGDbe1DqSAHmLXBzlXw+
         QpiPg/PG/+qqKrucqwHhslFcXSXkUaIHmCQLfLWFOwOIbfHdDohdTdffvO03GFL2s6g0
         Pmfox8vOqSMokqwaFELnE/7bH4l6Ao9R9AyFCmMZB3D0bumKTEP4SejvR4ZmNpQwIU+I
         Z42g==
X-Forwarded-Encrypted: i=1; AL+hErEBpffrV1hC8P4Lreb8yKYSj+PuJLah7uHGQGPZpOc2y2GMcB6cuoxsn5aaTariENicePLF9JHwSlWOpnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbSBlB4FGYoDHRpWqQr5LlU23KhwIyWIco8G7CvMTQ4QZCpOJa
	Vv1ewabUWqQ+LwqJl+e6EKivKjJBPzqpgwLfeEjcSG6taXnkULFkeJbEu2QiBiyV+1M=
X-Gm-Gg: AZFdTZcfTeWPcJ4pC3/ZIncv5ZeZA/FcciCtExiUK0MxUq/DZwcjqYGAKOU2u8eaT2f
	Ds6vL6JACrdQng3E9OPLD89ovywz5VF9NirvAhi02KHcKUv98tAttXjFQiRNHOoCcVUKlErF1rN
	dtMsE+rWn67vP+Nsl/Xfc59a8dCHmUgmS6l41g4cUPFMykFOpqtzstf7c+OliYeykpUK0TLH7pt
	aaaKdyq5C6jwS9wH7/ihAh4F57SyXxrI8dZHBgXdaVetq5ZXeedhcN4HLHd6B73z/ZcuqP8g95A
	D31PQtbYm5h7zfzKDZUlTxgXVsXiaQ4ZjObr3GK23/U+JlXTmfU5Wztc8nnJv6G9xGVaBZeVfzt
	urqqzThukCbKpPZTYNDIjus9KlzrtofWhQyauRFyjytXUUCPFbJIX/RB7y9l1g89bYeKJUke4Az
	R+E4hTgqEFyN7IGIPrbGiFVz7tHwXzFLwNHBQ1iuJ64qsITarMWDj9Q7qyRoG4Ed/ZhjrPVrgxc
	b/yK3FJ5hl3iZSQaJtY5tkEnJujE+rPaoLhnEBEvCOQRuswT5jUqFgYQehGhPJji//M5Wk6yyD+
	Ql2w0LYPXd/uZWuzfmEYOOMoskR3lSb2X0jrJPBC+a/MNrZAvF1Ep8e0Any7yNosUEK4Qorv8zr
	ehp/xTsh7t2ziE1z7qzyAA3IH3IjJxH6SOIFHXLFO4JMD6iur2QrLGADjfBT4DAqV8zqSQfB1s8
	hZCIGFyR7arncvn+pMuqgnwDPRVwTYCxPV9MBbkGHFclkBAUpX8we4yCfaZHEooyWzfIfKZv5zm
	FMdZesPDk5i76qG5MpGya+iiXlp/TeSvSRIfQLeWejX
X-Received: by 2002:a05:690c:584:b0:8b5:5b0b:9061 with SMTP id 00721157ae682-8b660df4564mr33569107b3.98.1796595457641;
        Sun, 06 Dec 2026 14:17:37 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e12321sm36666957b3.44.2026.12.06.14.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:36 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:35 -0800
Message-ID: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] netconsole: give the console of each target a unique
	name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

0d97bae9abbe ("netconsole: register one console per target") calls the
console of a target netcons_<target name>, but only 15 characters of
that fit and a target made through configfs always has index 0, so
targets whose names start with the same seven characters all register
a console with the same name and index. At the moment that only means
that /proc/consoles can't tell them apart, but with the per-console
loglevel series [0] applied on top, the second such target fails to get
its directory in /sys/class/console, and the replay trigger planned for
netconsole [1] would go by the same names.

Patch 1 gives a new target the lowest index which no other target with
the same console name has. Two such targets then become, say,
netcons_target_0 and netcons_target_1, and a target with a short name
like foo is still netcons_foo0.

Patch 2 adds a selftest which creates two such targets and checks that
/proc/consoles lists a different console for each, since no test looks
at the console names so far.

Breno, 0d97bae9abbe says that names can collide, so you may well have
your own plans for this already. Patch 1 keeps the names you chose and
only uses the index to tell them apart, but please do tell me if you'd
rather go about it another way.

This is based on net-next, since 0d97bae9abbe isn't in mainline yet.

v2:

- Find the index in a single pass over the targets, and fail mkdir with
  -ENOSPC once a console name has no index left (Sashiko)
- Use Link: tags for the references in patch 1 (Andy)

v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com

Chris Down (2):
  netconsole: give the console of each target a unique name
  selftests: netconsole: check that targets get distinct console names

 drivers/net/netconsole.c                      | 65 ++++++++++++++++-
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
 3 files changed, 134 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.56.1

