Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711011;
	b=3rbLtfsGhytJWYuAfkjYI8Xibkvz5BE5U6kNqtiaOOanyqXRYFm1iRlNOzMPMq4RBFIQ
	 SHWEqxA7p5BbJN/rj1GlghLnqkyPTJO7tGjse4aQqDDBppmOziVE8rlUjmI8LydeLsZIa
	 bRPUajonxW7cyVPBAo0QNtZRhDn0kaUywHhDfDVSRNL9og2AU9RXZpPHKrpSxakFU+ANw
	 C5cFQMttt55lZgR492qBGejHQUZR/ST7IdicwPDepiqDoday8rHDv3E38CzoZ5ubhw3hL
	 xybKlYC79XLrsd5KiVgsYve8FAJGVpKTjqzVBL4A9ybHBErHw4WgRilex/r+sdjjbSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
	b=x/mkg9tM5/Pa/YtepXGHE8op4THTG+IbUjv8n8cFLDPImye2DPL7WoXky7omzyc8x6KN
	 nGIKtTQf0csLyiT+4RnLUUyBElgE1PinOUZ61UHnmJ/qElfRPkLTx5cVx4mIs9aZwQVpJ
	 5Ms0AuUq9zt3bN4VfIfwxnaw6rfAWe8R4KW8VYcUQOVntwm77cn84zqtCcN7usJuqmRJa
	 fLTUOlwX0s4ggFQINfaUaT6Zl+cIFxeH9BnbsJv58WZKxo58FO7dYI5pnkcaUpFbG+nmI
	 Y0I/uzCEFTGM1Fk1gntQn2oTbNDnIE+uSHxFURZq9Lu4b1qOE67oyrlxlftLZPMtFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dDre5UXo;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC6A606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC6A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dDre5UXo
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4cd576f2aso31259087b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711009; x=1797315809; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
        b=dDre5UXoc7kdjzWFO+DHHFLXQ/RHiXTN9geZOxlJFqiM4+IkaoWNNjgUokygZvB0wR
         +GMIp4KosFLm1i4qp8J4QdBSIIrzM35h64a7IYPrya/9jOpsS/UdTZCp0WQmKlVprReu
         XT05/CumtTRRSZwE4Nbb1tpvD2DOH6hiQCONw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711009; x=1797315809;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
        b=HtUcUInZLk93Dyxj8PJR9Yc27QBZl6dIghDku1ZCdvWVahGC2Gvtv0aSZrs83l8c6s
         THibM767aYzutNU00OjM1yEvhvf1sY641fSTOzV8QS6wZHygf1XhivYADypXolEMx+o4
         cwLqavgNqo0yx6XTDRdxN+dxZ2Q/qhxOkLwabOt9LCu5mJQru7oFKfpHV8JNpeY6cY08
         4PqaxiZN1yyuaCoCoe5W/h+uPSMzd6QObTeMtOA9xwrMjAzqf0+7PIWb7D8HDCEY5iBt
         dYbiz0vp4YtQbrYCnuHe85nhdG3LVdk2jjE+SxAJztzd7okZVPic8rE3JZMM2QarOmbK
         NAgg==
X-Forwarded-Encrypted: i=1; AL+hErFz2d7vRnoaxDD96If+IauvABWreuq/iA4/DlwlUkrQvgwXq5MONCnDwG2el21D40BoEST7pAdi0CbjZsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsqQzvzFtjzcxf1uxg6ZjO1ePZUebfAlAeVSvbniiDTQL0q8nO
	nBS19b6b+VJ9DQDg5TtQ47+nlNBYeTYuunJw6M7eroWLJbwqaMH9zs8YIGAHc6x+Sw4=
X-Gm-Gg: AZFdTZd2VM12rF0/fLH6AuSSQO5s47RFnB+uz/JyiYmeOvbbOCwYIsRNqaeHrZsp9cG
	Esjxo4EZIOR3Gu8GbN9GNfzsb9uzbp+kkCLWp3/Silo23TqCCjMjSEgmLE6qXub1Ej6W8js1UGt
	9MWbCTAgt1egREn+zvEUWrqjrnJZ9QJT6+MTw1mDM4vmUsFiBmDbmNSagEzaqhdHNVOl06nSmYs
	J87IMB3DaKwJS6nV5y4BWYq3kjhALFxUHZ0OGxOvNsP2oJ9yKSHCVTVyda6ps3im50IcB4ptx75
	lIWb6Nw1Elv7oeoLLt9i2J1kPUgLl1FRitSWg3om/f8afxrBlb7JIphoiB7En0WYaGH3A+gqKSC
	cGBkCJn+cmKxhpScQB353O77cZEiHx6Nzj526Ko7nJPT8QCVKn/o7ZjG6h8jIlFP/OenOiYUi/4
	CB++Rm54GeoYIP7+SEf94oPXAXiKp8slUjQPevLdwgIEMh9UI8H7+w4Kp4EZuOL2SL0teLp91VC
	GZ5WPP/QHMKRc8PN+Uw+M+wKBBl55EQWev5N33SW9HrZ0zFFzYh6TiPpjxOAkQ7+1raThrQwcdI
	QdubTIv18f6BKK2QTlo3NGNzOHtJnIQKUczNmfmVRjS4QykGDmTLRKKgTSdQDML9msvu/8VyUkq
	bzMVEvtEpGKKedX+EW5MocyX1wDjzHVbQs3l7djheTQKLKpuBqQc6AS9/xrb3QaNIxOMo+PvDrz
	vyg6+ubgvbHbnoYMgqD5mD+aOs99wwUIC6mtFQPf5uMNMvuc+rCpAhX76kwUUYCWeuq8MNe6vXE
	P2yEauGG1rJIZqdwweNjjI=
X-Received: by 2002:a05:690c:6182:b0:8b4:dba5:f101 with SMTP id 00721157ae682-8b660d9a90amr60488027b3.52.1796711009508;
        Mon, 07 Dec 2026 22:23:29 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm56369057b3.8.2026.12.07.22.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:28 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:26 -0800
Message-ID: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] liveupdate: Check the ioctl number before reading the
	user size
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    kernel-team@meta.com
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

luo_ioctl() and luo_session_ioctl() read the size field from the
argument before they check that the command is one of theirs. So
another driver's command whose number falls inside their ioctl table
fails with EFAULT instead of ENOTTY when its argument is NULL, eg.
TCGETS on /dev/liveupdate.

Patch 1 checks the command before calling get_user(), as fwctl already
does. Patch 2 extends the unknown_ioctl_number selftest with these
cases.

Chris Down (2):
  liveupdate: Check the ioctl number before reading the user size
  selftests/liveupdate: Test ENOTTY for foreign ioctls with a NULL
    argument

 kernel/liveupdate/luo_core.c                    |  7 ++++---
 kernel/liveupdate/luo_session.c                 |  7 ++++---
 tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
 3 files changed, 24 insertions(+), 7 deletions(-)


base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
-- 
2.56.1

