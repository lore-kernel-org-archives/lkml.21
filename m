Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443640;
	b=ktpbW01xD8M5KP9sE/TU8sY2/bLlAUh7aFl6Ocr8KiPJEdt7DMWlvKfm6H6W4swO48DU
	 N49EX1tXn0OPKb3TCb99fkYlqPwAsEqV6LJwsBJtdZCPd7ojOtCJNCDQjZj+Eg3PWgoiu
	 z0W07PTBH4+pQlHKWZrK7e4mKMq276J/phWeSv5Mc20lD7Ycl2EtIYCMVb2gnVUZFbQAw
	 BqDYRno694C+KjNSDOz/O2AMjeYd3/DYZCCcTsHlWfyRAmGqkNykMvSvtebCelMSQDLsi
	 4Axh48Nny/+to3nJ42GJ3srZNwQfV/qmc+7rATIleY0fiDbvSgy6WAXUW4jk/IdXpJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
	b=n5PgydLKM3KfpDoh2fLB5cDUATzdi0+3SdOXhy2QFJw0GmJGnEIVsDnZpf0eC8RAKhom
	 mHEOMqsEdw9pDIoeWCwGffYJxnV9SBPhb2X+JgcWIYxLDGm1EFx+oueZjj8ikAY1F6rrH
	 7rwsAa/Mr2kU2VV3Jmd/OINrgr+N96J5GJ4CQKXBCK2t2F7jtyh/P6ZkRlKP68Gi2l3F8
	 oxv5RzmF5t7rHTW2h1GjStTcA92qBXC+DBeerY+NOPskPT5IOs+CYo20oXQAZmHV4Hr8J
	 Fmsdqf9bJZSrxfbX+mYtK8Phq4e+TG6tlp3q5GLw+HmF6ebycnyVme+kCk4Rv+nmhxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z6dl48rv;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5ECF606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5ECF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z6dl48rv
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b77be1cc6dso1951046c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443639; x=1798048439; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
        b=Z6dl48rvAJ0lBKo/f0nWSiR1HZnKnY7zKLoHWFpGC7yj54flVv42VM7K5F/dVqFbaM
         ZjUctcK4m4/AXh+10HsUxgDtuqy5GmbRe6HjlkJ3nMdFrMjbjqnEB8BhVFD5HNBtntIr
         xPDl0c/QyXGY9Y2MUsHWsgG2c9rXspFUSzKcqh+FC9gHqfT3iAU4UeU4MQDUL3eD22+e
         eZjN5KAkVE7eDCK3Pl+FquBp86oAeIBn8lMqc7Gs7NjUtnGyn2PIVVTd7QiAk8nIdFjj
         dU9fZcdcvnNwRZ3+C74rmoqGx2qLIioWWwnPQ8oRL9cdpWqDf6Wn2pg12TgovmwVE/Ux
         hXZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443639; x=1798048439;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
        b=LZ0GfHbuEOVaWOBb7dshmJ0Oob2WhGXqeroh2XxQrLp9brY0Q0krx0+oZFbZm4G9By
         raXZCsowicAwwUMaEmPssKJr60V6CCeTKe+qf7EvoB6zfwGUoK+EY/GHbU+l7HHpMmiy
         LPeRjKTmMZVa3S262Jh74JFR+1jHhsZIN27lcwDtemcVQewNLhbfUJEXGnRpAaDvwqde
         NxMFgL2RnNrAMf5hUdp+ZLkZQfhUbZai7MwDZ0zyOtWRPB+IPzrhyILELyAUxnp3PIkr
         /6S/TJBhIloaWs04YJgnqqRW0Vo2FBe5D4u/275khyBitOdbLjsk399OEYVNvVHR7/Gi
         PsUA==
X-Forwarded-Encrypted: i=1; AL+hErGtid2854yuVsTFjLRA/s9BwXxNs4YIfOVK0WHKBB1I/6JIs7TAFqhl4KWoE72125gRLBM+t+se0bi7Ods=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpFZ2uLecp33mp9BRxXSJOO6q5N5hPZOIuRqwqEwNHiDSOiz6H
	3Bw1nppLBeXhRBU2z1PyqWcm1iUo9HLCAbZUy3xgU1w3rd9kvRZSW3eOoWLs4ohN4noCj6nLMiS
	zBA==
X-Received: from dyfi11.prod.google.com ([2002:a05:7300:238b:b0:38a:1dc9:156b])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2201:b0:38a:4b1b:1b3
 with SMTP id 5a478bee46e88-38a542fb013mr5353471eec.20.1797443638437; Wed, 16
 Dec 2026 09:53:58 -0800 (PST)
Date: Wed, 16 Dec 2026 17:53:56 +0000
In-Reply-To: <179742626857.3133.14554490153873412559@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179742626857.3133.14554490153873412559@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216175356.96733-1-elkin@google.com>
Subject: Re: [PATCH] can: virtio: clear vqs[] on error in virtio_can_find_vqs()
From: Elkin Cruz <elkin@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>, virtualization@lists.linux.dev, 
	linux-can@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, kuba@kernel.org, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-16, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] This patch stops the crash but leaves the device un-reset on
>   unbind after a failed resume.

Good catch Sashiko+Claude.

Sending a v2.

Thanks,
Elkin

pw-bot: cr
