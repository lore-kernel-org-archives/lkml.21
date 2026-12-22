Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963876;
	b=K6rO97dYEjyabYHWwoShNkOnpanec+qpMnwJdFPk3/iKIJ//wBCk0B0h3/tSVzpm4YlW
	 uIW7eC8s+//e7Kx0+xaDPn35Eme+1FaoQmuMSpwJYMg5KgQORIVLZSX6gSPqBlqig+jA2
	 pjSUs4uA9DreU1vfHgVTVhBawXS9Asx5V4E9HnW6Qf8E4A8/e6+CaSXhg2k2+YJEY9kCw
	 2qKumUFw7QnCw0na6QxgKy5OECl7tTYvmckaTzfzTQWQ9HiHs+hRUZEcOrvqSndry4zr3
	 A9WQocUrI8tL38o1PU17//ahgpNCOlSFlzeYKihtI+bTX8QrnSJ0pl+VgwbuPgzGIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ym6DufsgrtSZVxLeEzgrOyWGF7Rx3X3dD5x8Zhq/j3w=;
	b=1ywgFYw3dskSalW3O142jt3K7hWtNSTXoUqkrhrichvPoldCvacTg5kmyRYc7xRiHVj7
	 PpkqjkMjVea+nwxcYgcA99TQfzW7jVv7iAR9SqeookqrklLydXSvRDVgljMAW3rilkYo+
	 np/dChmybfiMBiLsLgIpMk0WgtmcJxFcBwQ5iUWyH9QWQyQELThf/jMbe78oZpDeJ07my
	 q8wFvVKi5Zfx7w5eFGsxYuW5s4S2lxRamf/g+fbOjkrnZtNEepjqCwQdnrvrq4zr7kfcs
	 ldp33aMY5zzo4nh+yWVQ7WWP3nu++yz4crCV9sgWFe39e8bUpn1VL/2+Kannt0xHb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBwo7IvF;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C71B606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C71B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBwo7IvF
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso10418885ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963876; x=1798568676; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ym6DufsgrtSZVxLeEzgrOyWGF7Rx3X3dD5x8Zhq/j3w=;
        b=DBwo7IvFVvxA2xmTcFrAWlLgi6Jh/B7vurGnfDhHREXx3n6gV45Alddl5bC92YjVKq
         v0lyoYAnIwKCvWT8m5IPmxlBvtM8LO9P81i4ChLfrKyrk4nCBR0NI9lThsdqXxK2PEGc
         MaGTQsPRuFxRvMedVTXyU4aELUQ9fHDVx/DGmCSZfE4tBIHiHBssL2frxaaqa32QqqHz
         +pF8l7Vz+PPK6EfbNT2M4zPIlFCH7V/N7MEJknEZqFPD7c9pxgdKBxNjGF8QWe71soL1
         dSmXzFrqJihGFyrZNUWj8FgvTrNI8GhUnDAJyPLP2QZE99TkQH4YHRtjcGI+EvFZ/qtZ
         MNXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963876; x=1798568676;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ym6DufsgrtSZVxLeEzgrOyWGF7Rx3X3dD5x8Zhq/j3w=;
        b=Pr17WZcOh1JqAP3LfCG3IaE1sA8VeFoY8tCYHPeJ3EiHyQivfBtwdtYbMG70GHPMU8
         qhJmiB20tmuSJBnfqXN8gMQ/S3IRiMO/DE8eMq1mJdSwaFmEK5Sk/orcZDiRbk6haJoG
         E7Jw03ohpOSi9YD+3FUKblRlRUhJlj+4h8yCZQW/4na0cpsGMgOIiBHPDHqEJ+XVttFx
         LR7gHgzbMU3rl0vUN/z/f928+PUbAZcJWIHXS+BiaK8GP48rYFi/zovooc/nFWstxvny
         NGWpU5PHKyGuCO6UdYM24sipYmwsDTpqizXENH2B6Qcw0u4uiRhaZppcvbnw78AyIzTf
         tiWQ==
X-Forwarded-Encrypted: i=1; AL+hErGztCe/kfbDL4E7uNHzcyhbplNzjn/2fLWb/yt8yrYVnjo+AOPFSWGKARKCv9BuyN7A4plvKxhvJmC0rhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt/Cg8ZzN6uR0evO1ZaSigAZZ821OElMyPJ/7cjHvFUmAdO2OX
	xWs7+2INhmo6tURfWXMO/XSZ7yKtAqL7tVlQScsof2FEGN3ooTwLfVh4Oyx8f4C6rcvOsh+Zoqv
	SMcMnIClnbNx75aQtBYxYrmWO4tf5ibwDZA==
X-Received: from pjbem24.prod.google.com ([2002:a17:90b:158:b0:3b9:c4f7:2acd])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:10c8:b0:3bb:d322:7bd6 with SMTP id 98e67ed59e1d1-3bbd3228496mr687355a91.48.1797963875582;
 Tue, 22 Dec 2026 10:24:35 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:34 +0000
In-Reply-To: <20261221155332.92609-4-sieberf@amazon.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221155332.92609-1-sieberf@amazon.com> <20261221155332.92609-4-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182434.236225-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 3/3] PCI: pciehp: Remove devices below a slot whose
 power control reads off
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"

Hey Fernand,

On Mon, 21 Dec 2026 17:53:32 +0200, Fernand Sieber wrote:
> Skip the early return while devices are enumerated below the slot, and
> remove them as for a slot that reads powered on.

Looks clean to me, and the lock ordering with pci_bus_sem and empty-bus
check both hold up.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
