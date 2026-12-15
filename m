Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.94.96.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322488;
	b=1NgDjqqn5HpHVY0yBVFLkYNB7jY9xwa/UZaiybNmYdq00bKQvIcCpG1xHaSbAtX/RHR1
	 S1ZvAVbO0cZukeMZJwrCD2wfYOhgb4xhrbffbp4YroKMU++HQYynihM6bi+Vdf9x915Da
	 MTHwn5G5tnhrbFhn9UKbjC9PCu8RUg2IRQ3kqhk6zOjrynRUCZURvhWnq8xDgHwrK0WG1
	 TmTSNrjkjiH1xU/kuErEODYUXAaM0pDBFBhciA2NtCRiyw58h1aZ5/Q9beGoRMqu1jN/a
	 IvS7sg3Gjb++MtucwlfSU3CGsTJPt/WV76K8ARFYqiYcifUy5IlxutEm9bNtbBlLTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322488;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hHZywf3rK/eQyMccVO36e3dqLLX6YF9xBBdBB0qd2fw=;
	b=oksuIE4RYTTUitBpnIGCoR5lM7wxjcO9oMKwpRFzhnvIrSa+zijh0C6CrWlMrD0nPUIk
	 /pl1aT99xbYPH/9fWOwE2KxGL+wALwGvPIWr6ZAn+QzlKnZoSD59SN5fo83cvfi2ddqou
	 YLgfGSveD35S+Cjb3K4NimUnrMTBICJEo3JFQs4qI51DYwPm2Q39wpcwvs67naDgpFeZL
	 jjG2AzP4HktOVktQik+5fhkk9soheSBASxHD87boyiYqjwmAJTW1rNo2VPAkapTEf9aut
	 S59RCbS2sqUFrDnqhSDRpQwQLu4Evb2ku31qzeA7gPTmU4RI5fhTnwPsCEZ3NYLCasA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smayr.name;
	spf=pass smtp.mailfrom=smayr.name;
	dkim=pass header.d=smayr.name header.i=@smayr.name header.a=rsa-sha256 header.s=gm0 header.b="vh5hFM/Z";
	arc=none smtp.remote-ip=141.94.96.22
Received: from o0.gomailify.com (o0.gomailify.com [141.94.96.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0206606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0206606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smayr.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smayr.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smayr.name header.i=@smayr.name header.a=rsa-sha256 header.s=gm0 header.b=vh5hFM/Z
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hHZywf3rK/eQyMccVO36e3dqLLX6YF9xBBdBB0qd2fw=;
 c=simple/simple; d=smayr.name;
 h=from:to:subject:date:message-id:mime-version:content-type; s=gm0;
 t=1797322480; v=1; x=1797927280;
 b=vh5hFM/ZsvhdaFIvplznyH1f1zzeFK8wRVlezFZWZ95LBGOKjxL8sIMrN3Oz0ANqWeGGZ25s
 fpyEhgCdAw2kqLlnqfZCoWH92jbDDxErzdXFPvplKdSJznFAXvhV7LjmCIgY82Mbr8S2o9zeMo6
 XTMOXLJfpVOQpq6jUD7L2eynNL0neouv0euG/n+9TGlFR6oCjHIDeavlPfe18NlbFZ6EF27Z6Bz
 WZq1vHLPljdXJm6/YTOGBVXS4N1+wVvHSqgJ/DPdlaxTp+pvJAsvYQy7xfKaJdgAWGru+wxfPwv
 hsFYOAN4DQwDyvkEmQt4iMOXK7wtp3EKXnsbg3bzp6/oQ==
Received: from localhost.localdomain (81.217.57.14)
	by mx.gomailify.com with ESMTPS id f879ef8fc4345b6d;
	Tue, 15 Dec 2026 08:14:37 +0000
From: Sebastian Mayr <me@smayr.name>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	x86@kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/efistub: Avoid placing the kernel in MTRR-uncached RAM
Date: Tue, 15 Dec 2026 03:04:29 -0500
Message-Id: <20261215080429.69849-1-me@smayr.name>
X-Mailer: git-send-email 2.39.3 (Apple Git-145)
In-Reply-To: <20261128231650.20941-1-me@smayr.name>
References: <20261128231650.20941-1-me@smayr.name>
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

Hi Ard,

Gentle ping before the holidays in case this got missed. Anything I can
do to make this easier to review?

Thanks,
Sebastian
