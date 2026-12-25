Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194612;
	b=gQpYQXxTRMmWkeOa5SD+/qyTMzHhQPGu7jdTt0ML1p03SgBUrAUSlTJnHiqaBVhqvhK+
	 OgolSdRvVUiq288CFWuax7KNvLkhxrSIzZnt20bEWzM6UcnL4pucgITPy9Th3gkCmEWdI
	 Jfc/XnhAAX+O8z1gcxQNY/6JUzImXc61zbdxtm5/hwynq9GydPf2OcnyC7o1g86RP1PAf
	 BHsrjPYz0UosT9ejxQTfbmlFalFM1NS3dfo8fJs2gWFcpfNcr6MOSuYRIBLiVFQfS2wC9
	 nrGDB+7VfUz7UBxdIPxohSFxTyDCv3R0/CACy0Yh9GDE5J0OypwzFqOTkRMXU7q8zRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=mVlhynoVNysvWftSqGauNshmkfmr51oOWjSaTY9MKmpe+CRRdkkYwZpceioysaE8mX9f
	 nOofudll70DWzZeQ5qkPEG2BuqXLSeNViQS3a8E0ShqqrdiFTD2h95EHmVmijyd3HdMiQ
	 uF+hQ2S3TBahxcobfuhu+bnzNvgVmGeF6+sCX5ICKsEyXHeUsI1ykfkvkJrKaLeEn/d3i
	 1GNjJI/TwzP+qVh9Y335TuZaZ7aOMVummZLVZZ76m5wyJipC4lFvx4YiEj352gTkOzDYP
	 vYfqmyDS3K5JKrFcmP5zwJ5bWlzjglPKiOw1TsViyujY3HQDmhOFwxn30nUSWhJPymw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQ2Ig8Bh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C6C606A31A;
	Fri, 25 Dec 2026 10:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQ2Ig8Bh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760B11F000D9;
	Fri, 25 Dec 2026 10:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798194612;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bQ2Ig8BhKQZasCYbUTRj06381K6MGuwt+Qk/hEuYili8IvF+IVgr6K4agGsYonoHY
	 ZmHTwGDCjxwdmtBAMG4QR4kMSugcNpgMD0w1p3oBA9imI6HQtUl9Or/H/RNqS1Kjk0
	 adW+IUXB1NNxZpusYWwYKZpMxjUXuFWdaw2ABx6iK2TCT8yge1qSSx82zSUWNwdUcP
	 JhgvUpIve0dOLZtKaHN2sQrZxw/gwTB/mVhNuCU8ajkL7A1SQOb3NC8MqgA0XGdv3l
	 fpvbge1iN4QgkgpfAbFYmQLMNATuOVk7oRATXXu0/6JhCW0i7SDyrOCkIKDhJp0fsi
	 ntYsMqh4jT9xA==
From: netdev-bot+sinfo@kernel.org
To: Vikas Gupta <vikas.gupta@broadcom.com>
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Subject: Re: [PATCH net 0/2] bnge fixes
Date: Fri, 25 Dec 2026 10:30:11 +0000
Message-ID: <179819461105.3287.12784259334507189140@kernel.org>
In-Reply-To: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
References: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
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

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
