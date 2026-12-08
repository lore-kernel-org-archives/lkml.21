Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701243;
	b=F8W8DO7pQ8+NFs2lXd5kTdhPehpmcP7fzIqgTFZgXfXK4u4ux7SOI7wcri+9xBJ474fL
	 M2Jf8kmd9S+QQvcWHKE3R79uC+i9x8LQAdNkHYUR4DH/MQtg3quyTgct+s/H3cldxtjAM
	 SPQ16qshfASDAffvKZ4b2CwaOFPcU6nYWl3OROnK4j2HRnjEJUKqDTOnLcJfIWlT2tOuO
	 WHGTBNCtOFHPM04a9cvSMeKcmJunXlKVuuboTyYNPS1q47utY/11nyyAV4sKl81YeQeII
	 HMFDU/d2kABiSucPdZtO1uSa5kENGzOJ28SQn7HMGesFQOpsE0uanal6Kz/CWHP1sOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=YmSLW2+iSbYfjPcb34TGCDZc5DlzCGJaugQKB/iyjMU=;
	b=IeMGCK2yc7JFxy8rTOqvMBiw4toqe8rLHwFsr9RgfEFAxExVANnDWrb2NMSUycnIyhhm
	 x/qSEkd2Gf04yGo5oCyRacdV7IYsfNxji6qfYWcYeJBDqAesm5m1OfwBQnlYiJ0tRYv57
	 v7TycnSMd1rfvScqDB5QkVWnIm5ZzBfui0dBVbxLUEq/NqLiwUxl0itAb+gfj0YX2Lle8
	 SCqJ6ARMU+bAHLZqcgbdhqs7hTSvNIJ8jP1/dsG8Qtdv80POQYSLx1M2GPPHOsTx9H5/1
	 +0m5hjDSKJ6iXmqnmmOA41xPFjsny09nkRKu8328xAFwJEwXbmol3FxE1wDJHv/F/kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTneUBxA;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90F3606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTneUBxA
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so4574064a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701241; x=1797306041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YmSLW2+iSbYfjPcb34TGCDZc5DlzCGJaugQKB/iyjMU=;
        b=TTneUBxAVfUpHfNDgstW473FLiE84ZjzHn8Bew4noJxzw659PQ0siaa6rNQWZy9yAj
         LMh3M95EKsEcK4mbC0y90XDbbipMD5f5J8mlKA8sQWL5aGxX+s5bPffXJqOJPwbj96gQ
         IcTjaw3nNEXp5v/gQfgLHbZPJq1tjmHuwO+GMbeF8v9zQFoF8vLiVd60ccg2Pwp+5hk/
         ZIkCLrYyxnUtbMXUWdTHU8jwdSZl5pmZAWa6f3rnKjPIlYSVMPYd2dE7CWCvatboe9wQ
         mrARXbBbq/vf2RKYlFn0XniD12brzdkOK0MxmtHybI7wKxlq7QQJfHl26ZEdV8mmWsxY
         BRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701241; x=1797306041;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YmSLW2+iSbYfjPcb34TGCDZc5DlzCGJaugQKB/iyjMU=;
        b=DdijpDw0q8nULLiW9bYN+kogq6vmVEOsal26/HXQ0XLSZjgHG6yNB0TGY4Nl4q+pnc
         lJ6+M/HmI7sVq5D/ifZz/8H0ZiAkvIqbrIDxtzTehkJewbzTixmXm05WlXb/KNTjauZ3
         +ecgU3a7bJSIEbycx38wLRAtai/Mv+JgShJ7so30rkEsVbvckjGFf+2GIMaF0NwgQ6FJ
         qOZuQnK3lElGnAxB9dwi6FNgmW7J128FppzsxMjeQBmFfN5fCECyTBlUytwDBojn9TYs
         +hj+/gJQiZPa5TBU4DnyVo1aNHn51cdJ3GCHBr0AZwnC3VMRqxmTz8C2UbhiWs+CjNou
         RWTw==
X-Forwarded-Encrypted: i=1; AL+hErGFk0USdt/ZpEqVm/IkaNlps1RjfNDYk5c8+vsOUY/0zC34+MtWEeMr4YVc826YDXDNhd+5Xl2/eNyMyU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjSlVSnmrqrMmswI3gAKZf9rZSYJzWzGmVzUNMppYVXE/03K5j
	vE1J/zYXGEyieVqAHmEkmWsW5MLTlXJGSRKTq3PD7fWlf/gePCSHPSCH
X-Gm-Gg: AZFdTZdSFOkCFHmMRdokqqjSh14IGFF0AWhqpLnhvbeWea0hccFP1xVTiePr1RJhFqq
	GnNgCPgkqQdGeGjyE+3RbxSKxue6CEsDsSQTOxXUZHN8ilgd2rZQ51MpkcX6uKwWW3fWQecX/SC
	j/01fQODWJTvXGOp8aKqmp+COqRttNR+mUcQGNEXJUCQqQnCwgNw05hiGPJz1fi8+O+dbjd5aWz
	e4X1Whwhwzy8/CM0VKADm00LE5eC0JKOU9UHkKuPtVxjkxCSgR9alx9pmw1pmwZfh4zobytb+zS
	ffasJrLxdmez0SewagyBa3fuQqrjsfjf4uEu3rAGFieq78HwGcEGMBXuA7NbOKqR38HgoMQW95X
	IVl6bKejgi4iMeNRbCsFTVH8XfjmNMZB7S7jrtU9CVSHmpPXkiZ+0qVOZNR347tlwlqjy7WkXpv
	EE10cqreX+cbAYltA/2s6wVWXA85KCcelOIBJOviXEefpyKkuVJtG1lEsZa+sPs3twrbdzi6Wu7
	od8AQLOwhZdW0bqX3kEEwqZN3xW5LopoYOv8MCdTd5YigPDrl1vZvwJYp5W5DPnayy6h/Xw3H11
	KVgWPlYzcqdYA8Y08L/12CXIOL8CzO4FY3RRGuGNuDYLbq807BIDwb0PuH8NGXUMUsp7qZbAGQ=
	=
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cd with SMTP id 4fb4d7f45d1cf-6bcc04e445dmr6442875a12.2.1796701241194;
        Mon, 07 Dec 2026 19:40:41 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:39 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	mvohra@vmware.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 3/5] ip6_gre: classify the inner packet once on transmit
Date: Tue,  8 Dec 2026 06:40:08 +0300
Message-ID: <20261208034018.216108-3-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179630154116.3146.4207161011188835860@kernel.org>
References: <20261202123613.1708463-4-littlesmilingcloud@gmail.com> <179630154116.3146.4207161011188835860@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

I kept the patches separate in v9. Patch 3 fixes the length check
and passes the inner protocol to ip6_tnl_xmit(), which then inherits
the hop limit without walking VLAN tags after encapsulation.

You're right about the intermediate state: patch 3 still leaves the
native ip6erspan dispatch, truncation checks, ICMP error family, and
the shared MTU floor based on skb->protocol. Patch 4 switches those
decisions to payload_protocol. I narrowed the helper comment to its
header guarantees and explained this split in the v9 commit messages.

Thanks,
Anton
