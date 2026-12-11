Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003123;
	b=jmZ+HfBXANUiExuKB1NqCbUXUTZWnnwRlr4URO19jehlYGQ+EVGDtNEeHmi1P58nDzHT
	 7pXKeP8KqJkjvXv7ci9jQsaesYN9vMAPoH1RkCLzdAh2stZKRvACQNahAEeLpWOLEPtf6
	 gkeGIDSqLoQE2AlV3dshRNaXYA8LTgofGml//+CD3Vq851aIyAteEnmXMzeH/ypguoLny
	 V2DC9OvbXC+YJSLCtZnJY3zr7GpYk93lt0ycU9ITKhHV/pK0iuW0vnLMPx+x9FOQbtaJZ
	 oZJKN2UiabckdpMDk2XTA5oF9NgE1rt5/5XpDsgoK87b/Ke1QTLwT/sfUSZkp7druww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003123;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:X-Mailer:From:
	 To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=Wf8MIlWFBRffsBDS6JNCK/BP0q1FLWXtTEI6qes0r3c=;
	b=MjPY5kCrbh77nfmjwy8YPOGglalBKDUvyo9ZGAL/vVck6v/sELKLHwgeeunNRdSz+V62
	 RB/G1WWo46vOwIyo8ZgmcuAfnQbxkMX3aq1xusM03EOgoQAGUBv6E4kwW3FTvd3evi15n
	 1iKXBZdUYw2oliyVCC55L7uVgHvLAhKsqKfXXjsyfw7vMinyr/LHdN0q9RedfI09BL2u+
	 j/13S8Gw4FnphMAEueEHx7B4hVe8IHKWdK5kIoH+Q0lRgJGDtW6SR64G8CdHKNDkRCCva
	 cjqD2HLo3ivS2zDRxJezgQQxP781EHDvSg4L8OExdMeYhCYCen83t2DzcHRBr7Q6Qvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=JsusZX+b;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=SVZwh8Nd;
	arc=none smtp.remote-ip=54.240.48.185
Received: from a48-185.smtp-out.amazonses.com (a48-185.smtp-out.amazonses.com [54.240.48.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D242606A329;
	Fri, 11 Dec 2026 15:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D242606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=JsusZX+b;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=SVZwh8Nd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797003121;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Wf8MIlWFBRffsBDS6JNCK/BP0q1FLWXtTEI6qes0r3c=;
	b=JsusZX+bJquJ8LZ2XfcaDyBzU74jgbeuYWBY1lXX0AIEuIutAJx1tKSG0eXmU1o6
	bMTJkr/KACNH4IejiFwKhGlk74CNzvLeKFcHOAfRvUqryU6Eu35/d0EMe8KQOpZMnws
	IrUAvVuLI8zp9dfmiZZ9psrVPKCCLe5pPUNix/FQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797003121;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Wf8MIlWFBRffsBDS6JNCK/BP0q1FLWXtTEI6qes0r3c=;
	b=SVZwh8NdE2k59SQdit+RQO3/7qB/Ms0dPLOHrnOh04J2vx6oIwuT3U8zVzdvERdF
	PyV2zNIK1PnL6HeqSOhsVOiDkwy8RVrzMr6inPhy0g9jMzm6nFcWQRJLFT4lfNMOBWE
	QjH3CJclZVj9UnYwjT5rIrWWbZdWA7ZspQ0vHSsI=
In-Reply-To: <PfgBS3E0SBGJN_FiGOv9zA@sntech.de>
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a265bb927d-d0ed8075-1961-4fdd-a0ba-7247a88a78ad-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Fri, 11 Dec 2026 15:32:01 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.48.185

On Fri, 11 Dec 2026 at 11:03:30 +0100, Heiko Stuebner wrote:
> we generally expect real names here please.

Thanks, Heiko. I'll sign off with my real name in v3.
