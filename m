Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895970;
	b=TTbfBYsMSYyMyyuT5fFJUFNdbVxbVznNP6w6lWQRhC6pdg0E3LaEVkjsdWMGxK/tBw07
	 RORcdFLc2jnEcLKFGOl7eoGd7BSoPFTmP0LN9fHPaqLjZsxeSI3jt5pEdlSK6GTQG5R53
	 rEpDb1xZSAFqdJNp3lx8c5ximDBZSHyJUUE/62QbYw/E6SjFdYM+1X4YvAViTqIeOkx1X
	 3gI9MJr6TRhPNDDAGIcDJS1e3ybD+ukKR2qdZ1pYLtBzoX9vbAGlEgVyCrWrTZqGPBXa8
	 +EhZtt1vDk1sI7KZXRxYZRoPKA0JBYGkZUQFnGL86N0VG0jDc3OYl9iAG3iVmAPYxEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895970;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=331sjBBZkrcLMrORrGDYBNiUWnmU+TaPGggWhaQwNOQ=;
	b=JvlBmFK7h1cr0G0rCsdS78CLpxUDF7Kn0r2VzlItEU32gweo4IHAQvCj8CdIYtwYn0CN
	 1WmI16EXRp13KVd+hcrbQaQ6Ezi8TVeCn8YlqiojiR0ZZVXQ3pR7tOSssz9hrmzTDZWkP
	 fNPmkVfQwjIhk2E98+Eaof/2afVamyipSBXIZFdHNZJ6y0+otbLronZ3P3LNesTquY9+A
	 mq5jgT+KsPxAx0iz+WclRu06GN6ldY+WM5f/mIeg6Tv90PxKTWzaIhoFT/d/tKx2Gev8U
	 HjjlEH+ocdD+qlsnGgeAI8qknuGyFvwf5KJoJ9z9L/8+JlBBl0hCLa/CrzXUArwyz/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kXw+y2Ii;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02FC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kXw+y2Ii
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jlSWf1PLLzMlvk;
	Thu, 10 Dec 2026 10:46:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796895966;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=331sjBBZkrcLMrORrGDYBNiUWnmU+TaPGggWhaQwNOQ=;
	b=kXw+y2IiQZ3BjTNBTQMPb/rnhweKskzi32RvOLpN6LfxtO+4cCUgU7ruLkzwUV+vQngLmu
	tfQd0a0fW9b1AoMV6/8dfMoqaSYkYyjpJmNfcZ9DMHP+ed6yk28OP9ulCweE/JVnOZsCCj
	PyMMlvrv9jwIQOAwpY6f9tNTbn16xlNpqlrw0pZIxUpCX2VskW2K0tGdRXN1tuxaLc2eXU
	w47g4lM7vCKemeBYQuhC/CpBhJA6w0Al0w+ziNm+FNUSD9D6EneumTBfFrhimtX4CqbHKl
	dv9QWWJfdXlJ/nJih2gEW6z6lFCqLPBZCIqv5QSB/+aK/tn752Ydu/8LlPCefw==
From: Alexander Warth <alexander.warth@mailbox.org>
To: Ruka Yoshida <p5cn97m7@s.okayama-u.ac.jp>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	NvD Ss <nvd210@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/tsc: Require a deviating refined calibration to be reproduced
Date: Thu, 10 Dec 2026 10:45:44 +0100
Message-ID: <20261210094544.3673028-1-alexander.warth@mailbox.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <82172ce3-325f-4c21-bd00-7511ad337729@s.okayama-u.ac.jp>
References: <20261208082825.2965621-1-alexander.warth@mailbox.org> <82172ce3-325f-4c21-bd00-7511ad337729@s.okayama-u.ac.jp>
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
X-MBO-RS-ID: 5a3e42fc2a40067d04d
X-MBO-RS-META: r6nhqaio46bgaf9azb7mki747ziiwstd

On Thu, 10 Dec 2026 17:15:26 +0900, Ruka Yoshida wrote:
> All 15 boots discarded the first refined calibration sample,
> accepted the second sample, and retained the TSC as the active
> clocksource.
[...]
> Tested-by: Ruka Yoshida <p5cn97m7@s.okayama-u.ac.jp>

Hi Ruka,

thank you for testing v2 so thoroughly and for publishing the logs.
This is the first result for v2 from a machine other than mine, and
the 15 consecutive warm reboots make it a solid one.

If a v3 becomes necessary and the code is unchanged, I will carry
your Tested-by.

I appreciate the time and care you have put into this.

Best regards,
Alexander
