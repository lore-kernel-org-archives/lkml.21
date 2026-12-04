Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400275;
	b=2GWXH/G6I8qylfRjMHppbNjLSzLklHAmvN9DR0k1zQG9OTos61iGtCIkSwUcUwCrtn8b
	 wInDj1jIts9+Vw9cmcxYmlWp0gPclLcWNFaOlO67BXV6tyAmNOH7APp9LuRLJjrPADPvp
	 n9XqXs58WwuTxx7wxEZetx5sGQYljYcLl2+OTAk6qg/Obh76CTDP6Aq2qt/S3WYiOCzJ9
	 Zm15OhaQkBcuiwl4GP9wKyy/6xxOJNsAEsC329yf3SQXZ5jRFsWZ29oTlpPP10/C+obos
	 1qYTuKMJb332LnjeLp8Zuh5/w+//SfKRf7AOj9yjFWPDo48V1EtDZGBqjAfz0zMd9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8KcV64+3gQKxSy5KvyaBw1KpSBhTdnaQcDjQVOcu99c=;
	b=ERc/UbgBs5iA4kFP3Dy+9FSfTlJIHpl0nDa0cpjs7sSGvb54ny03Jd/7QBaO6MBNy9AB
	 C1qxEZro5bw8ktbWuMuf/zYo3BTQCwB0Ta0PN6MOnWKLYInuk8oF48PaYy2WZuLST2XEr
	 0ZZJbUZFV/SbqBk9LebdAQc67d/u4z/JmIWmFFohN+jyF42EFcHUN2JGtpxzXMaP7rFI0
	 jhVkFNrpIOV1ZxyOvwLPM9dAcrLL0o90SbJ9FXfGvZSQdZW0Eb1zTgkz3qv7MMSCnYrpu
	 ibQYc1BaPDbI2T259Lk4nWyaomKDuntWswtnrNQ4HRmEwjK9klwCMvif0+um7bYsR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO4CGWjD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6F3606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO4CGWjD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so9872995e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400274; x=1797005074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KcV64+3gQKxSy5KvyaBw1KpSBhTdnaQcDjQVOcu99c=;
        b=NO4CGWjD5mx7Pgd4Txi3NHoi6BLb/hJjGU1IgIfqeR5FI95Yd2VUoiH6PfwlxnHM+T
         0Ll4WEMwYW8b+oV94fB43PZtqKhGBYqCJod/erSU9TcKDT7CrnKx59/lUc61ghq4tHy9
         lfNJzdWnEW9b2s17S9riGOBBrY5TxaIQ8HQgpW96srXlp55TUIg4KhQ4c3nvMUTKH5Lt
         gmFRE+SMD+/hM34T50eXBxFOK0JorpZS4UliXyAjCdYRPqJXSM+ZMXW15uWDGIby2TxS
         xP/df6fDDWsJVzYLcxLgowdbfVsHKddCYNHc1C0W+hwAYKsVulIyTVB/mmOGJ/qF1Dc6
         HX7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400274; x=1797005074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8KcV64+3gQKxSy5KvyaBw1KpSBhTdnaQcDjQVOcu99c=;
        b=tbKx8Nko5W+MECry2cTtm4jsfuS9s/dgwmTXVTVV+cRVg5D2MhHSLEjrxJHcM9CmyQ
         lbpR5MdZk94uZn0IGNqNCVxIzd+SAZK3Nw8PH74g26UmF4XD7d6z07Vay+qNI6H53eYG
         jdrMNprGQFOJFFxJIguMPcSvJLusUjRwtMPZGm4GNJUrjePlyXpgQ+b3sGjWhQ3bRQEk
         0n3SwoZ7wKqrpkKFP1BQjZKvT6j17Srb53jHS23ff5jjGdXhZN7Nq9JbAsTthkntsaEU
         lss4NPIMJXdnfYzqI4Pc5VDGwo/qAS60PdCnDNHMv8Nmh685Q+97sIPq1QPDEMJh0gC1
         kdXQ==
X-Forwarded-Encrypted: i=1; AL+hErGGUZ6WWwcXGk80IZXsXVPEb4W7iTSSvPQ4Pbth8CbGCxSELeFRqih8JwgzWgopuWpFBFqqfgxL2YnA/h8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8k76jUNFYpKtRimBTFRBj+wUqEwkWJvmsFIJuG9Iu+NPy/VJu+
	hqIdy2DUUE3Sd90cGo20MsJkFPMfkyNO6m6HezeOVWr0ciXrO8Brsad2
X-Gm-Gg: AZFdTZeJ8Efv4nvok3ALCK09UcCtVvYzqxPkhdbheSIUybgzn2G0McdhWMBUv9g2elo
	7M7OQg6NzzWVT1tQOO13x+rX29/d10nh+UnNm+UkJMZJHgQRmzzdFV5JeL/xSu1dsH/4QTtALFM
	kaKBjA5rLY1zVWtoZfSNlcb3CPfE7QAkb+wpi5mEydCkqFpWG90w63IUVHwILjjsadgJeDwkaCk
	uGB+ypPt8DtA8t/k2x1wSynxo06021Np451Alr38WZu+kWVEhQM7qnByNEHqhqv+0JLdoKjux3V
	rzLv69Cj1YdW14XyNk7H6Kd1cw7o8NoqctNj22U7o9UfuiQzZxX4UwxuaBOSD/lDc+Ba5/Lwx0E
	0Og4qBY9r5AWiChpst5WxCSJuqbrNmQFvXEet8FVtZf6Onh+O3Jo9qoVVmrzNROGLUiY7SXJ0rU
	HpnaB69rd/4qjzcXwsKu4xUg6FPBJM8t0R7Et4rfKyJMY6y+A+lWEGWovN8gRA+DBY9ItGnZcCY
	k/gU0FiYI6JxGe33Zm5V4q42/sYQngIw88/Z5MeK5q5vJ28fZOFYHG3jg2+BulWyjPOSnb2+hE8
	iQrLMXsKIYgNa0H6i5lYuekmF2yDgnq8mfG4tag=
X-Received: by 2002:a05:600c:4fd1:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bbeb8bf3e4mr49921045e9.9.1796400273721;
        Fri, 04 Dec 2026 08:04:33 -0800 (PST)
Received: from debian-ql.TELEVIC.com ([84.199.255.188])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm158369685e9.15.2026.12.04.08.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:04:33 -0800 (PST)
From: Qing Lee <l.qing95@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: ipset: do not exceed maxelem when reusing a deleted slot
Date: Fri,  4 Dec 2026 17:04:22 +0100
Message-ID: <20261204160422.181200-1-l.qing95@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179639924046.3305.14799040042850658552@kernel.org>
References: <179639924046.3305.14799040042850658552@kernel.org>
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

Hi,

This bug was observed during real-world testing on an embedded Linux 6.18
system running an iptables rule with a hash:ip ipset configured with a
small maxelem (5) and a timeout.

After a previously inserted entry expired/was removed from a bucket and
5 other IPs subsequently filled the set to maxelem, inserting another IP
that hashed into the bucket with the deleted slot succeeded, resulting in
`ipset list` reporting 6 entries with `maxelem 5`.

From there, I traced the issue to mtype_add() in
net/netfilter/ipset/ip_set_hash_gen.h, verified it is still present in
nf.git, and compile-tested the patch with W=1.

Thanks,
Qing
