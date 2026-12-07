Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673010;
	b=zCMAinZoDtkVM/wR1BMp/ozquOgT+VbY+BKWgWBIt6wgbGi6IXyMadpU2Xd7L0bHdanJ
	 JXKWPox0IvNtTiU7Eq+7lrdur2Oea9rzCV/63ccIO5ylTUfrc0kAt2rr2badH3aDpcwIp
	 yp2HdO/GXiFZ9EHVMQnWLGNbeSQR6ohTVVB3oNaHF0D5bAYLIaVDnrrFszAdtasszLUv0
	 wmbY/cdO0X1bDfIfS7gPFJKB/78TZkgb9Jt0oc04Z0i9krIzsHac+BNUKBjuzb5HSInNf
	 aboh3sBoNS0Oq/FZzonbLEUd5ZXR90XnZmtT6t46LUMNTHzd4tSRaoaBPRPJVcxMGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673010;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Message-ID:
	 In-Reply-To:References:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ThZ54yPczSWkoooaaen1lyS6vMnjCdhCSvPOl3gHXaE=;
	b=p2Kr1MD9KGLOcFlG4i34L6XiztUalhX9t+lQSgoentryA/ZtbihjwczITLnAwkOmRKGf
	 wwMtn7oaRElREUxx3Qx3j3a30veRhhy0lgD9cglcqUpdXTubcbx5S0l4fDJ0IlUlG63Wa
	 vSdktK+am+ROkVAyOXtN4xGXIsurxm7CdTDcO44zAupxIqRNULu4E1y5DajfCClA9VCaR
	 TJ6JneR5GMhOo12zuJmhazuHKQ51YKwMc3gea+8TplW+CaKLOUvIjoQEHRJN2HCx8TEgP
	 2jaDqp27hyQPQDr3K9WG6Knjh07rHhlKSsLphZ3ipIBjNAi8vs3mV/JHjzefcSy53uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aclaesson.com;
	spf=pass smtp.mailfrom=aclaesson.com;
	dkim=pass header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=FKrZXtCm;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B895B606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B895B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=FKrZXtCm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aclaesson.com;
	s=protonmail2; t=1796673002; x=1796932202;
	bh=ThZ54yPczSWkoooaaen1lyS6vMnjCdhCSvPOl3gHXaE=;
	h=From:Date:Message-ID:In-Reply-To:References:To:Cc:Subject:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=FKrZXtCm0d8kiH5djjmQ+Js4zJt9AMFZBZE5o6LZWmc27/KSk2kM7A96flM1Ml9Mx
	 hGe1ITPdZodrB0QC4izBYB98rV8uigwxbmT7MVKkmrigiFvypjM5kjNtiyrXzQ8Ktp
	 vDL3bXb2smpb8CcpfSJ93PBd4AiDrwyXoxWEbaYyAKSPaVZ1CJ8wun5fPWx+XmcHTP
	 16yaPR9ojVJRw1bKOQ5palQx43QxSonT+kCcyJLf+/2n1m1uGBIgXG0pXm83fDi/c7
	 mw4Jm17hpZub+MmKSrrfoX9yTZ9yDXU45w7z8cXDBlxgroSs9yc+d3htG5+jyfZ6YG
	 xN+rr2tjkNACA==
X-Pm-Submission-Id: 4jjt3q4zn6z2ScmL
From: Andreas Claesson <andreas@aclaesson.com>
Date: Mon, 07 Dec 2026 19:49:58 +0000
Message-ID: <179667299819.849650.14310097680122964499@aclaesson.com>
In-Reply-To: <20261207190257.3215720-1-icb@fastmail.org>
References: <20261207-ksmbd-conn-state-rsp-v4-1-fc78223c05a6@aclaesson.com>
 <20261207190257.3215720-1-icb@fastmail.org>
To: Ian Bridges <icb@fastmail.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>,
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] ksmbd: build a response when the connection state
 stops a request
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 01:02:57PM -0600, Ian Bridges wrote:
> work->sess is NULL for a single SESSION_SETUP, so this block does not
> handle it. A signed single SESSION_SETUP gets an unsigned response, and
> an encrypted single SESSION_SETUP is answered without encryption. Is
> that intended?

Hi Ian,

You are right, and it is not intended. smb2_check_user_session()
attaches no session for a SESSION_SETUP, so a single SESSION_SETUP
skips that block: a signed one gets an unsigned response, and an
encrypted one is answered in plaintext, because the encryption step
needs work->sess. Both sentences of the commit message are wrong for
this case. Sashiko's review of v4 reports the same two cases and three
more points on credits and on how the session state is read.

Namjae, before I send a v5: every version has added cases to this
function, and the reviews still find more. A much smaller fix would be
to send no response at all when the connection state stops a request:
set work->send_no_response and return SERVER_HANDLER_ABORT. A single
request got no response before this patch either, and it needs no
signing or credit handling. The cost is that the responses to the
earlier commands of a compound are dropped as well.

Would you prefer that, or should I fix the open points in the current
approach?

Thanks,
Andreas
