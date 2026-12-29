Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798525694;
	b=PR2IVeb6GK86Dy50xH08RrhAgNa2sp0O2P+diO7UgDo7wzpLcfMBR+C/45MVfogZAbHr
	 7OMSvu+TdiiDH5GwZRv5ZQsVBMcHSc+IiqyvSqOf3sB3mfCcqfz+GhrhfZhI2Gel56rCy
	 St2F3peuPd8fMRPrannhvErh9vaFdoy63aeF8Ke7LZO6Z+MlW0q7vKteEvlrF1NdxBGj1
	 /vBJDVZi0C8/cvI/Er2M0THyXt7tzRrlSTCKZ6MabvlzaH8YoFQC0edFAIK45RyyrBeSb
	 A9n9MGlXa7NLKvvLKUMPXDJkKR4fQJRF4Bj7MDlqXU/dI0MzEVCdHn9tE0vGefLFlQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525694;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=fNzVhbccRCN1ap1Zwn9lu2Kz6wblgYm9s/LZ5IMcDnI=;
	b=Zs6RYeHll3JtK4IwoZCihNT+jY2zcaRVUQ0UBjYsSX/SzhvOxTwHF3Ne2YPm7W52R8bl
	 82GPJuzhcpCVZm6p2Tn8YmkDKnBcHcxLkd+zrIvTQwjsvDFDmKlrUOPBIKC+U9gKBj8IT
	 5vEszuZX9RP2NIQPqw3zIXUWpLjJrXVMlSw9vHsBYuyOa4+rz3Wp2DZ5UYGujqo2m9/I+
	 Guh8Jp1KV3Bp5LBco6tDED+bZ0o0hpetXNZfDmytRazJfHNyeF5w6iwYX9ztr2O969zfA
	 2Y8GZOzDc3WoBuBCfXbhEtCmfG46SmgyPfI+6B3JbI3szLyn+tys9P3/1AZa5OjqCnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=F4OSFqNU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38CD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=F4OSFqNU
ARC-Seal: i=1; a=rsa-sha256; t=1798525685; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=HI3tBTwUyuddk95gmVwNJKIyrrT5Og3kL5qiTB6wFufdlmqBS1YwUVbKIFifPYmNUe1T9cqxuuLXfE6nOHdmTP5XRrLb8XnHUKw4MQpr+/QpJSpwuRph3+9vPd3biaiZ4zR9XuY+8oA3o3qKd1OzWd+vL7yYWDn0qhTvZ5G2fFY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798525685; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fNzVhbccRCN1ap1Zwn9lu2Kz6wblgYm9s/LZ5IMcDnI=; 
	b=divqNiTJ/XwVbrxSCxAKmwtjkOh3W5jHnoWanae350/NdRS/l85lmzd5zNLMFwhupYyiAdO1nvpmQ+9o3wQRUfFZe8p2kMPDn+Cfc4nBQ8scx9VWw71I2Iq4XESC3PK2mAVDn+fV4gb2TlmbsIIDomaJwrib2UuGkzCy1X/Lmas=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=F4OSFqNUbmzSa9snq2aEVllrEWq5M2W9Cs/m7KaiWeeYt5Yk8EK+4IVoWJe5XRBhAoDkR/LR1Exz3Lb3v180WxKPPOFGBSUOQQYmMeEQ/PSz+YOAzyHDCLD5/FPz7RpKZa7Z9bXWjA3GYeEso30hR1GwZMu0ZeTMTJDQCOntPl8=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=fNzVhbccRCN1ap1Zwn9lu2Kz6wblgYm9s/LZ5IMcDnI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798525679536216.69954501385882;
	Mon, 28 Dec 2026 22:27:59 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Milan Broz <gmazyland@gmail.com>,
	Ignat Korchagin <ignat@linux.win>
Cc: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Yu Junzhe <junzheyu1@gmail.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dm-crypt: fix sleep in atomic context with eboiv and elephant
Date: Mon, 28 Dec 2026 22:27:57 -0800
Message-ID: <20261229062757.86337-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <05af0ce5-395c-4b14-be3d-25ecab54400b@gmail.com>
References: <20261227070123.46943-1-laveeshb@laveeshbansal.com> <05af0ce5-395c-4b14-be3d-25ecab54400b@gmail.com>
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
X-ZohoMailClient: External

Hey Milan, Ignat

On Mon, 28 Dec 2026 19:42:44 +0100, Milan Broz wrote:
> Elephant and eboiv were intended to provide compatibility with AES-CBC
> BitLocker. No other mode than CBC (and perhaps even no other cipher
> than AES) should be used with it.
>
> I think we can limit it to this if needed.

I looked into this. The limit would be a breaking change though. For
example a plain dm-crypt volume using aes-xts-eboiv would no longer open
even without no_read_workqueue. I want to double check if we are ok with
it.

Thanks
Laveesh
