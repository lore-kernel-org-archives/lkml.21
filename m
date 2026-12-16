Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396611;
	b=IlLyRjpiwK7qYMdF9flRGKBLmQdXFtoLgbplJ7DasYoJMXLlIYJs+X39C8qiMPtWVXi1
	 r2zJjqZIFXzRgskkIhhh60Lg9rn1nj3D6OeMbKPDFxuLWd1H5gmIaPe0fyRTrgxLHT6Wg
	 z3AM8C5aNKGoeCDJIW+YrmXZ2gXj6Uk0/dHSen3hcJTXpjQky/5nEWFj0XG6ZhKY9TvP5
	 PA/vjWa6RGwWWyK+1mMgxLy1xwrk2rjZcH1hmVA1u7mLZR9kgaSn7vSUBrD6BFpch4Ahq
	 IjXb6jJTg2cRXpQbX+lf4nVoisxD46zbFVwnOp/8Gai2xUXuE0KUfCRRsdSMoKdwOcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Reply-To:Date:
	 Mime-Version:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uH1CsBjYAoCCEkJRKgQ2GZVeAj6NGU/YrsarPghd6ZY=;
	b=uLFgjqg4ARmMujPgwNzxkRXH2dNHza6H5kFUBDCzyaUaT+MKSvEF9itudMRuj1Cdy/5I
	 o9oNj7TQ5DFHgljX3c3+czxG7zVvVwh9ud4DsfJdmpSv0d+6hCm3PK3zG6+w+GGyR53aD
	 TVjuzfz4BV50+eIcW93moq3FT6ukEskcia2PpyNiOuVJ/OJUAiaSHlH+5KNlvGCR4tm28
	 B3o+cD3kLIe9aT6ZI6vjtDaq35jMcvDKOeoGPHLXTA0n1HVyRR6XIt2PQ3y5M9ZQGi/uz
	 aOFCSaOGw9VvbE0ZPnBvy3PQEYdQNMebm0mUXmKojSJg+h2yUncJlU/TxsQSsTXrIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="kN++e/Wc";
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221F0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kN++e/Wc
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f4d184de76so14066695ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797396610; x=1798001410; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uH1CsBjYAoCCEkJRKgQ2GZVeAj6NGU/YrsarPghd6ZY=;
        b=kN++e/WcNlqY+xnb6Wmsfevz2JtHS6vLnJUh3G9ZnvcMPIcv2slpWriV3s60WD3HZo
         cYtlnHEghyc/GC/3hx92+jqacb/M64BUf/DowH8up0BpRKGW3up4MVkeAvjYvLQUchxs
         oLn3Im95eWE0ouZwwF91/o4zUbetJRwdDNynjL90vqk7zJ0oWFl5GxqnPEbNUIEidzJs
         9wgMseWaNHN8vkaWeG/LdLtT8lNiXU0c96ND06+o27Y/udazOqpX4dLMXgn92sIXJ2QC
         jQp4LfElOMp4ronwl41R+JX5E6Zd8DodTv3D3MA/BFnQfHviZIBkHvIYmCRZ0GTYXssH
         oYdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396610; x=1798001410;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uH1CsBjYAoCCEkJRKgQ2GZVeAj6NGU/YrsarPghd6ZY=;
        b=A674ZHHH8YK/TWTolfqznSLCw/JUjlEAskq5CbYQzfR/adExGrky9ig/+OW7OpNI11
         iV/EvKoCwJThEVcYFyC32K0chLnHYTqssjvloUjS+8L6YWbpebH9HKCczHmbMF1+Si29
         SHhvHSEzmLZ7dsIdKIs26L8Hsp6nPd1zcLCfwzLpixHIVCWSLFn2IGe2bsGkKpLuU608
         IPNPWtoeTHXOiBIrNpfx6ZsPkw7RygOlo062ft9qmDlGxYdIcwrbxqV733oqr0kxfVgg
         pR40J7Ycp/Q6n+98wu/qFU/LYeuLOX/XkNUs8kqtOLkpzw9vxb3JE0PeqBnT3HBpVNpc
         TK3Q==
X-Forwarded-Encrypted: i=1; AL+hErHzRVFo/NVvk5xHdY5wbt4ZnaeWZbkvnzLYBQ9nHQtgsNAnPrx4pGh2g5aMVxpZaLQ4ywMo+1HAEGfsH7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf7h4BXqnfi7dgZdws8pPw9PylnozxtlTEHR7my0r0hziUg+Qj
	TJgUNj8v8DtoiInIcvXILAvIg1BQSNYljuXsU7ycS1B8l7mEU3XloX3qhzmJt/DzgJ3TR3lHdI0
	OxtAOIg==
X-Received: from plgo4.prod.google.com ([2002:a17:902:d4c4:b0:2f0:3ff9:fe74])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:fdae:b0:2ea:19bc:2fe2
 with SMTP id d9443c01a7336-2f51f155041mr13249265ad.10.1797396610162; Tue, 15
 Dec 2026 20:50:10 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:50:03 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216045003.68712-1-seanjc@google.com>
Subject: [ANNOUNCE] PUCK Agenda - 2026.12.16 - Game on!
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

PUCK is on for tomorrow (today, for many of you).

It'll be the last PUCK instance of 2026 as I (and many others) will be (mostly)
offline next two weeks.
