Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954289;
	b=aWQkLyTYMssdltBGMhZgkwhNBIHqnqj6i3T8LUhtHe0dwiLxKW8EfrzMq5xhSgAgLLUD
	 GIuoDueXBVMBzDcGueuwSm+K72Fc9vd/NhVzy8Nj8B32UFRn3e2DwYTq39ihPfd9osw26
	 3KMShBLMgcJCmhblt0o9QI5xjeMpKhDUj+vLxsLdlrPzPRGX/AxjadTUEG5nB5xIE/h2A
	 VYxkChnH8xE2un0si9fCVaAyqUvs9ipw/7XrkUCtuoX7YesoKtee49l4ZEdpa5PTDMa7w
	 ROVxkspFbyQW4KI+4Dkjndgd1FbvNrjQb/EVPtaixL+1fZMqsQolw4tOePqDDak4CKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lR6yVqQYpyGlabnjLfOWdW4t5HX09tfL06n+5XiwZ5E=;
	b=GtPLP+p0ChElhWLaYpi9QMmdiAGtNqtewRTdydiqvWCzTZqVofFSPCqdFxJXdGXjP2oa
	 P/xScK0vs0zdvef3aQRWjSyjnor572gFpl/mX+YTj06zq4d6o0Qu2Bg8mg7yl+ls2O4HD
	 o5y5XWb6B66LLvfCTpQjc7HxlW1NLp9g9aRRkmLemj7bzaQM0h0yc1CBJwhBYdJbjD8BA
	 pjSvctxBTkkBM6WCX0vMMje5FJeqYkigcS+tjWlOTSWx3F1gcxX+7Fvzo5ScKewcJN9TJ
	 x/A3j+nfdF4Zxerb5p2wJfAw5Uel9tj56aZdJjank/jLXZ8kQlP5LHjvrbl5QTS3Q9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWGLoMlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46BD606A327;
	Fri, 11 Dec 2026 01:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWGLoMlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 105011F0093B;
	Fri, 11 Dec 2026 01:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954288;
	bh=lR6yVqQYpyGlabnjLfOWdW4t5HX09tfL06n+5XiwZ5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hWGLoMlSRs+PsJvQ0zUgIY9yN9F4K4zdHYz5FvjxBdT2KD4h86JE1LploVurOCsl/
	 3JWavH2Biycd2Wox0iRgysX9iLZoJXil9mJArHieT1ZCcQ2qOfh+hKA8DlJZqQDq0w
	 2QrDt4uowzRyDq8RWipRG6WirOZKhmSWPidxTNPM6KXY1QFanrsqg6gVxC5X7HkBz/
	 RgiTTjfc/BE6KXkPfJT1pfEYj+Wv30iZD8gT31rlFyMlAI311RxW1mP3G2caAPeAFS
	 ub75qr5pMlXaS1RU2Pzb8OdmUdY1+Geb2Zai/UZVDxuQ3qh8khFLpkdImaejLIkIsn
	 lOtW7A4BfE/HA==
From: SJ Park <sj@kernel.org>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	kexec@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
Date: Thu, 10 Dec 2026 17:58:00 -0800
Message-ID: <20261211015801.93582-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
References: 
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

On Thu, 10 Dec 2026 14:13:52 +0200 "Mike Rapoport (Microsoft)" <rppt@kernel.org> wrote:

> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
> 
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
> 
> Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com/
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
