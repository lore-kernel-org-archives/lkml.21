Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127120;
	b=Ku8M3B0e0E7m87EtbwUcg5sqnLvsO1SchOPupaYkLTitBMV/j+HvH/sz/jRvq1oo/78i
	 TJauIQtyCVKmpDIByFxDvkMlCORVQc8zwo/DWnU53DESlJKi6KdclSmRVz792G0sy1LZ4
	 YPa/wSa9mF/iuPQpyrPFWOoW3OULZpnXWu1TCi9mM/Gm55kJS3eiXfOKyqKH+sjUyQ4kI
	 yVagIIldFFz6xZYk9Ekaotc77SysTpG19viJq6XqHGsm41PH8KhZEch4cfXyN1fJ3/CL6
	 oWrAxJGbQ2vuJMexYCecg4c3vLJ1HjDWzRckutj2FrrTzCp1JO71nRJlHQVetvxmdqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=X+CpW+58MPbBqOli1JPuattiGHLGGROXeAPTJhhIDNM=;
	b=oDS8K1a17FJdWA9OwdZRpjm19FLsNkybd85mFTdrMPhy1PE+InpUlsRjmdN0WEBpZehf
	 tlYWsFYt3N0wV39fpnq/AK5dTnDP7eyDc4BuSWker+qvsgCv7CjoFxSEH4umjMwaca87Z
	 O78AG4uq0ukWi6VU5o1IRCPhu1Ly56zi3FCOHQ1kZomoyTplaoBthzxFysMEZ9VxqPoUb
	 nzVn+Lmf/HcMH0yLvGXSWGkRB0icZTG+p5ZKQLCz/7qpANjEqJ+cYVoXQefjfY7xU/NKZ
	 4btoN/092Ozi3eZE3IaZB3H+ARjS8tIazcGg8DA2nj5RPG66CajaSzA014XW4RHV8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Z8W4ndZW;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E54606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E54606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Z8W4ndZW
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-924a08243a5so18468486d6.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798127119; x=1798731919; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+CpW+58MPbBqOli1JPuattiGHLGGROXeAPTJhhIDNM=;
        b=Z8W4ndZWsgfHLXare3KD25EmTmIICxIbDhQfsmPJwT3OqWstKaVMLLi6uaKIRBd8xm
         JO60ziDNvRwv9hGngSWGWiPzJxBlyRv9l/jijTXsAvsSlREv8fPmqWCw2tpuFiHHWpP9
         kEKIxmhzPSkTs4LNMzFh/r1roIL0Fv38O31HcAIeJ8ChN1Q+YrOeOA/r3zdQAC76oHiI
         nQjfFmJxgcVz8zMgOp3MY34AhPnhNLm6uYFl8UFj0Y/BlzQyuTmLhMwN+v9eLLkbJCkJ
         2comQvhojBe4Y8LKlwZ6Iujc496I6g77QXZvupRw2XiU4A93Q8XPvvzd3MfGvIYH9LfP
         RhJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798127119; x=1798731919;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+CpW+58MPbBqOli1JPuattiGHLGGROXeAPTJhhIDNM=;
        b=E1VmVyOHe5XC6YhHCdVS/GL59FeteCFucEeUqjEokhXQkOjMo57yQihblT3TQ58MU0
         EKQ3bDvjiqNqjgI4Mv1/q4ejtCsXF9Xh6HlI19LAfgDmKTWeGnjUDY/rPTzvWTtejhAR
         VqbhJO5qpg6cbfrKXfabG72UY5yQGiIRTF8kHuqn9edDci6YV9vTlnyKTwsAAmArLO65
         b666Lz3pfaKyGziy+rQE01IgfQQKy/fi9RppXdxFkKmqZ4rpqgLpld8fu16j0gCi8Hda
         muz8J99j+0kk2ZZo9C5XHJIO+S0XByf0Xg3o8wfnKmPCBd2R4zOeifwNsO7gsSQCZUq0
         J+1Q==
X-Forwarded-Encrypted: i=1; AL+hErHuLzXslk+ZxNTrz2G54oIec0mRLWh6278oz9Fg2E0JX2pbLnZSoeC10fgfvrzt5zVJYzJrUBep1mhhfPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyGeIrEXPlkfuQ1fUvMdLieDFxFqC9SYA/KTSJ78uTdzuv3GXS
	8iJ+42feVQ0gPlH4StRfzbHrRSoTljC5Pv94RllQ0+/3ieccRZcSxf25WCcWcwa1DA==
X-Gm-Gg: AZFdTZf8HIfdGCcLH/+gRlWTblL23vfXQDW2gP55zknRfhjxPxVJ9u0KpVj5AX1I2uh
	CgcdISZQ56KY8OX8Bk8MrKEbq0uNHsM+11KXSwheMaJtG5y+5/x2t2Ug8lNWBaPYHglHu/laNRE
	3e8gMyzcjuCm2NgfoD3ybZoUt3EgTXSnE9tSoFbH40TqIQaIivl2yJoNhtScH+/fRLpKVj7uC4G
	wQrFgxkNJZ37Lak12m+7TsT8yF/LIHv3GCE1KFwZS4w/LPob4iZoWShWi5EAS1JyVFKmCFuE/Op
	NA2UQQx368AcjwuVyL6kFNfFoMqsmQsNQcEVdIb0GxRcXCLLeKFiIfeLOPX9tkHTihy/1PffBPD
	kEpWbYf1yBlXUjJf6SckfDiHlZBaApRcckewuv/aBfxYZrEt494c0+m4kaZQEjdSwIxe126DtUL
	RIyi1WYZwWhBc7eBn6YAc2Trq7p1TWtPQlbH4LZjeLJX+7IDHNQzi+YSbUn1GtkXM3vl9DgqKxL
	wUEiMphKmFwb2WqI+DXX2TrzF2RlDoPj03IBUgiO3RlqP0+TWgmbZLwzcvqE7h+9oxyqYXxAD5x
	OQC37bbtu0py0aBVOKShCr7YjHyg3OsaZ/eRKywhcE6meAJ2ItgJKx/VScs+yBKOFSsVIRCn
X-Received: by 2002:a05:6214:240f:b0:924:8f7f:ea9a with SMTP id 6a1803df08f44-9249fe45a08mr181282216d6.21.1798127115792;
        Thu, 24 Dec 2026 07:45:15 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249e3907aesm77943776d6.45.2026.12.24.07.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:45:15 -0800 (PST)
Date: Thu, 24 Dec 2026 10:45:13 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 6/6] usb: gadget: gadgetfs: avoid writing through the
 const setup pointer
Message-ID: <e39a471b-ddcb-4d52-b780-a535ac085717@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>
 <a542aae9-1cd1-4333-a9ad-76f1dc4bcedf@rowland.harvard.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a542aae9-1cd1-4333-a9ad-76f1dc4bcedf@rowland.harvard.edu>

On Thu, Dec 24, 2026 at 10:43:45AM -0500, Alan Stern wrote:
> Now that I've gone through the entire series, one thing sticks out: 
> Patch 2/6 (always allocate a separate buffer for control-IN data) is (or 
> maybe I should say, could be) rendered unnecessary by the later patch 
> 5/6.  Consider dropping it.
--^

Oops, I meant 4/6.  Sorry.

Alan Stern
