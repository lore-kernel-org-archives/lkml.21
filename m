Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034451;
	b=3z/FvYhfdqZC64lMdbaqp0ps4dIH/w8KIcnY/jsfhTczlWd4vVHi7FLZSwC8vcdyUjMR
	 aVM7d8oJ7duPC2J3kGLiehqXhztSr6AuslSbi4Ceo+/0EYUyDF60n71s2L688A9QGnRMH
	 /HuHkggURxQd8D8gVkBAJfKdDZZ9gqrCjPGSK6q5mFWAHXhfRi5/BFDmRdqcfMLa4dvwL
	 YTOE6TEwaqoytQWFe4lMQWjFZEKaNqq/pTp3RzfuJOrP5hw2simTq7iiNyhvTH6krk/HA
	 queTz6NqsxieY+8YNP2ZfnspUEdoobFswCe37BWPpfJhVJs6jmTtRN6cCAK9Hk/xgHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
	b=Gdl/yRia//YfRqmith+8tbVkVMp0H9UdAAobq7Ooa4kz32ujl7QzL8ZuZo+6ZDJlFJTr
	 ZmSiFShMMLzbC0zRZm2Q+Ck+3NguX9GKNMpPj6UYuq9yj7ql4VfeMlkMZAN81bCoLtIJt
	 Nq8jDLDbkxDhkAX/3fezgcczwwM3mCL1fBMi04OmoHT8ho3JLs9NaXUn94WWL6Y4vc1pR
	 8mXKoLO1FohVJGd9C3pAo5uyFp76v+VSF525YE4iQ4uRxqGKF9fUUtGo3ZfaQRAM6occf
	 XZDfNH8HhnfiSRyMrum8qG2w7arU6ETdT6D9zgEFuT7a04gXEkJ/IDf44c+dw7lV1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=laPJ2j1p;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90938606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90938606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=laPJ2j1p
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c8410f28so378176366b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798034449; x=1798639249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
        b=laPJ2j1pIyyZLJ3G1OJJ+jeC7WAsWFrdTG4EbLa3w764GkcCF6nqyu9dLeGyReJLVY
         fB0HTQ60fLTpVQc/90kasGPw7znnrZrXY4nRZPSpgNWBUtuKhtWP60c0XNfJ99e8Tt30
         vIAKOVjbLGdx/ZSxlPZ4cuZlJcKABR/B/fxYc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034449; x=1798639249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
        b=KaSGNSONoueqFGSw+yEAvSxRc4tu15Rrsacm/keaiXT4jqa12P31DhoelpzuV7eBP8
         JIFNv18fMR8OrvdlWAC1YV3uvY8aYiZ2GE/THdrzIp0kSBerR7jIKqDYTPvoI8yOP9oY
         iIUSWcHQPOLxKPJPCr3DUIESBMNNf8p2zIN3AVH3zxxWRUtt7cg42j1qGAmZuYtCyUn8
         K7XnxBdsqdpPUgAnl6WyW5zn7FoxPprxruCZfs7RgoAvM/Tm8/V3UvY19hyePJXyjtHu
         Hv/lZ3TIToXGkSdMAajuiRrmGrCAt/cTlFOpxqSzR8PBj3Ec5h8nBuX2StZWRZgREift
         lFjw==
X-Forwarded-Encrypted: i=1; AL+hErHIkt/cAWPDCgoANqOPKAVKsG+qKDblFfd6SJg7VPW/V6UsDXqpvp2Z1T1x/jyr7Qu6seZxMm3+FHj886M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7WAecEgqJ7hUl4cOSTMZDQlyLQDnkr/LQeO26NSXiGthEo2vN
	lKMJil6TDwMj1vDelJAR8pSYTIMVwu8B32E/mY4CUES7agQulr41qpPVVFoDksU5lA==
X-Gm-Gg: AZFdTZdhH6Ih9O1aI2BeT4/qxKTPJ/GMehQEltXhu8imMMa9cSbU3BxsK52eFleQzXW
	xMoFzF3wxh0Wr6PJ+VWsNmB7jMwEVQqNj2Fz95HnWOVlPSwuaPmdVt/lXoFz+1xqK28FnosOOt3
	YJf9qpn7nkQ9muv6x31xd3lhM+fOOtOy+OcP1de88sdV2JLpNozhR8qMgQ2Ce6VW509LKrmlAY1
	+gCili3LEiPcZx0FcS9YQHaL+/0VsvWPupfdFKnek2aWvidYCGo2pU5VgVegZm/AqAsasDDcbNH
	MkpS2UWw/fF7760bCF60WuIlc/7MExZPg7b1IwYb5dybO2DpS5fHhMbSNhIvfLh8ewDhn6KTuks
	SdOByzhQsAfLRyd820XdLa8XsKr7/R3v1nfEPIYJZLW+Yyzij/0BNfQsONSsTTQFTDQAg7TiEY1
	kuXpuXKgFFw0qlwS9nKcqueokn50tAhfo7Tn1llWAb7w3A2eBQUlwzxRvf49wHZtERvQnjmcuFa
	cMtoNDiU4chpzSO8NXd+l74/Gg/TTD7ruOkaq70oAo/q+IAYSXk6AF1b4TVgyR8T1Yxaqi2osl4
	K65H+suzclI1LW4NZ3glBlqATp2TXeZKNd+wyLCakBzDdsenpuLMgd/VhHbx73Zl/6/Y+CzCWsb
	404Z4a0kO39VchOWRRg==
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id a640c23a62f3a-c59e139e0f0mr491734166b.28.1798034448831;
        Wed, 23 Dec 2026 06:00:48 -0800 (PST)
Received: from localhost (66.122.147.34.bc.googleusercontent.com. [34.147.122.66])
        by smtp.gmail.com with UTF8SMTPSA id a640c23a62f3a-c599a5cb4bcsm331284966b.25.2026.12.23.06.00.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 06:00:48 -0800 (PST)
From: Andrei Kuchynski <akuchynski@chromium.org>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Wed, 23 Dec 2026 14:00:47 +0000
Message-ID: <20261223140047.1414687-1-akuchynski@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261211161608.1773-2-tvlad744@gmail.com>
References: <20261211161608.1773-2-tvlad744@gmail.com>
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

On Fri, Dec 11, 2026 at 06:16:02PM +0200, Vladyslav Tymoshchuk wrote:
> Glue drivers such as ucsi_ccg, ucsi_stm32g0 and ucsi_glink register the
> same UCSI instance again after unregistering it. ucsi_unregister() leaves
> ucsi->connector pointing to freed memory, ucsi->ntfy set and
> EVENT_PENDING possibly set, which leads to use-after-free, double-free
> on a failed re-init, or dropped connector change events.
>
> Clear all three on unregister, and serialize ucsi_connector_change() with
> updates to ucsi->ntfy and ucsi->connector using a spinlock so a
> concurrent notification cannot schedule work on freed connectors.

Hi Vladyslav,

We need to protect ucsi->connector only, not ucsi->ntfy. Since only
ucsi->connector can lead to use-after-free. I would:
1. Keep the ucsi_connector_change() changes as you propose.

2. ucsi_init():
	for (...)
		ucsi_register_port();
	ucsi->ntfy = ntfy;
	scoped_guard()
		ucsi->connector = connector;

3. ucsi_unregister():
	scoped_guard()
		ucsi->connector = NULL;
	ucsi->ntfy = 0;
	for (...)
		ucsi_unregister_port(&connector[i]);
	kfree(connector);

4. Add at the very beginning of ucsi_unregister_port(), before
mutex_lock(&con->lock):
	disable_work_sync(&con->work);
This will cancel/wait for any work scheduled earlier.

Thanks,
Andrei
