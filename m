Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127276;
	b=O1UKB5BjsJewYSiHBo/b2sm1dx+uqd4lB9TsUOryJ59OOIdXmSg3EoxFirKVwzZJGEbY
	 UpKo0EW6QJfuod4X3MBxYHfoDJkYAFXLIXhfujx0fJMFRm3UWjyVTAGBPp4wCBU/R08MQ
	 JNT07lij7O2Ub5s8MV77/9QPPDf7eKo2FqAys3femOwDQxAaQbknLrwN5GsiCcxXBXTyc
	 qFHxa1QJedtY7HnbM9Jztz/+7c7V8VrJhr6RDXnwOsJPTjUTLYY0M/vJ7G+sYkYvexsP0
	 r2W4HKn1ZJ5cxjMNTc/C76DO6XUujIWeF+0RsRRzU5umzZeNu/eJ5SCFkn5YcGZIIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B1gJGuacL52wq7GGZyxE4ATjeUCvSaH/tdxpaGeo23s=;
	b=qW814LaFEQ34+W7jZi3VuSKQhVpSloIHxn85E3jiRRk/jczxcTGiaP3GNnklWIV3L73r
	 fuROKU12YeCwnzOkzBog5+F0gXIZpionsz1wmQx9YW5Mou5Q00MpOwObSDyifJs12IbiC
	 7TZYhW6PHEQzj40GoxJRuOpFh5MriXDG1uTIgfMRgZ7k4cQQmRNnOuKbXQd+0p+PYdaEs
	 UcJHZUJsEZ7SEaebnAgCCyzGT3HThqOzpXhdtE8UbyTCc3GRjyMwYIeDlCFeBd7nURTME
	 uhhMm1rTod/1kJV6TbOSlOQXkIBYPjV2iXUN48bJ+7QsJhMuXCSVAwHWLTl8ShyS9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="lk3/sLkC";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F5F606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lk3/sLkC
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b589050416so5161951c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796127274; x=1796732074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B1gJGuacL52wq7GGZyxE4ATjeUCvSaH/tdxpaGeo23s=;
        b=lk3/sLkCJAqEzHqx9LGWpKRKOyvkIcUwVdGHAMvp0832AXs2et3TJiqtVlPKRpRWQN
         wcXehSdgUqC3nOeILY8d6KkeBsm+zpll3mC9gognXliH4ulLePiKOIKk1r3YNTpG0u0W
         uIIMNz5/uExuuP+6EfckcsfH3DnQ+9Rr+Ho1cFBfD1hdb3dAbosvadBn6mGCl3JolPTx
         iaqNoFhDdrHg9Ahq9z7ARfqM6xTZ+7Qd8MtwHT0aNMdmB07SJSMmbz0M9EQKNxpNwCu0
         bIj0zWnwX5Myb696iqRFcobRh+PDT8Fq2dw4jiI2GK7EPmY5CUVkEEHF47366NLnimMx
         qICw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127274; x=1796732074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B1gJGuacL52wq7GGZyxE4ATjeUCvSaH/tdxpaGeo23s=;
        b=MgxMfH78obD+s4YSVUqa3o6XBA9bMHvKnjXeWb1O9Opwefap8C7ZuBXKtS3KYFhrN1
         5QPwTZqnvfNzsegMVNG+0wflVTBd75VAmom01cgyHMHGJZ/QKoTq2YZ07hz6TTAPg2Vc
         qTGO5AvAhrx8z6BzYALHbuLnYRQUYb1XeouLklSvwG+zyvPYGy8cwZCwPVn4ARgjq8ZW
         0yfAJqfSRcOG+B/r4H3ozEg05i4kbwEOKn5Z7WhhCFa1TADHGbQUwIsIUikHVNY64luW
         R7TYo7U1VKtyDKsC5mS+tC+/nXjzpg/4Mgt/m/yNGJC9TaHcgau6/XNjB/iv6j53mLsI
         Q+Yw==
X-Forwarded-Encrypted: i=1; AL+hErHHE8OLRJa7sKvPJ+pc+TcdjRHmZy4pg/mWbBGOcBpmur5hEpAoN88nRipSqv21BsbEyyh6ui2JYP1dASA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YNvrDXuxhH5Iw9AidAFGTDPFKhNfnzUPRrUv+pjWdQP3ZPKV3
	7fpA/xqpydMzU0l353f+Ha+DDJa/1GNAScGp5mUD5sAYFJ5RvE5nSJKTX2SszTpzHJs=
X-Gm-Gg: AZFdTZexDdvs0QXChheNqF8dFrVssWCgVJee+uAJa5B8lru2VSX0ig3jBXTalUoTDno
	DM1E+1qHEVZqsWGA8XQVl37hUXSRXlnlBbjKxPwNh44B+N6KPpYT48xHzUmegWbzDemHGxxn+g/
	ufr8w+lJOVMW2BXMjqGxATpAUhy4NHElkPLqK1MDTYZz5QsLCQubMVXhnAle3NvTrLqSPSHhNPx
	DEke58jNZIhdb9HqBL4PHTmBjB4Jxxt2B4o381fhZ5Q3Hdhm+HGYTLGencipGZfIEUm/Av/PEGA
	ufJjmM7eLUH5F15xmYoo2JbrvCyVGGRgY5huxKz2R4VxI7DrgsU6jUQc+fcKhrEvDgMEnUEd3Uk
	SybG0VAEHKyV6q1kBbV8sG5qneopSFAevbJJifHZtE6HLOA2aMLVigAMLOTHgxdylLHG2vqlmMK
	dWApHDCow7cTH5UxISze6wyDxf3C7JAwWb7fuQL5qwh2bgOZ8+TBtD3plI/pfkK11sGmpJwU9wj
	QnKf20G8W3X9tDTwbdGeSV0uR9Qbc27/90fld6oOnnhjxvuOPyGcPcyGhg5nvnBB1wg5MslIsTH
	LnF44uWtskIscRr7GwT5vOvt6nPZQldp8/25WudPe1mtPZoh8Vzq4SOux4HkbRSEjaFCYcf2lEe
	iBobG2ebqdIguSwSwJvKie6llP2J0AYn7yG6O8A==
X-Received: by 2002:a05:7022:ea8d:b0:1b2:373c:997 with SMTP id a92af1059eb24-1b5568f3c7bmr31965655c88.25.1796127274246;
        Tue, 01 Dec 2026 04:14:34 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:1c6a:9ff2:e8ec:1ba8])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm81548324c88.4.2026.12.01.04.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:14:33 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-tcp: drop the queue's reference to a timed-out request
Date: Tue,  1 Dec 2026 21:14:22 +0900
Message-ID: <20261201121422.2330695-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201080300.GE26508@lst.de>
References: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr> <20261130104901.2140780-1-yhlee@isslab.korea.ac.kr> <20261201080300.GE26508@lst.de>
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

On Tue, 1 Dec 2026 09:03:00 +0100, Christoph Hellwig wrote:
> Please always send new versions in new threads.

Understood, and sorry - I had already sent v3 into this thread before
your mail reached me.  Every later version will start its own thread.
