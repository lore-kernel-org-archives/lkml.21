Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776096;
	b=r9FCh4NjdejWOfLfGR+Pq0gxFLhb77hap+wQboPAtqHvauJQdaq4GbY5xN/vtf2NgxoE
	 pEo78uTyPLeDCxDAg0gpy0JkkSfj0bCcbA0OV/OQrl5LIrtbMetEKduEG6gMAjKRV6UD7
	 eZLDzwzoB/q1J9RupgPL9ev7lrclWPAWZ5c+/kbGUyFhdtUkjECi77ITJivSmotUMEA3l
	 GFP+xldsgNNghC6kexwKtQhfBl/ZUOiRJJAxLY7X8c57PhXgma52HxTTB4NptUK1iUxlM
	 cpyCIf/49WP/C7oOoF6ReGsEEc0fbwYDRVwb8maH1GMhSPf7NK1NNENbHkbON1cLMVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776096;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qwlin/LE4wWEdKRew9F1OHoAt66wqn+OAwW7Odg1oSQ=;
	b=yDQ3kpuZxTp00UBbg8dG7kvEGzS63XjgUDMtOs5vlSNTEwUMJ+2CHR/5nt7DFkc3whvJ
	 Hlt3p3k4p7/U5eEY9BJtPvv/rxkRCbgUXozcXsaelBFBMyYLy00YQvTWcxvpKKhkdfVmO
	 OpbkWkd2JjIPWI8QY7DnNW7moH335c9FP8PAHjbXDuakXob+CQrD/z14dumh8HSH05A0n
	 jNSFBJCYag+FzAC6SQO/YIhU+PAcTo8Xi6hsx+iluM2M7yT0Xw1mD1+nUpKrHx56PoO9C
	 H7T6ZY2vEHjX77xCKbbXTYuZvDzEZlCvfeFu+qWrCHx63W1A/LES8apSAUOg57QOGyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f6FGXCK7;
	arc=none smtp.remote-ip=95.215.58.4
Received: from mta1.migadu.com (out-4.mta1.migadu.com [95.215.58.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C1C606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C1C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f6FGXCK7
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xJoVxn8MXlD7Io586b30nUaxFXP4yHeJonwL8hbe2EE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797776093; v=1; x=1798380893;
 b=f6FGXCK7I0kViCYB7uT4Ftm7gaV4y2rKbDFzGLBz+UPaxndKkNmgWHnzDAFfQFVt9daw9ZW3
 8UYpa0DdNd6ns/oNQyfJ0oSQyIk6efHIWT4B6VSnLXRcULFbcoeVpY2tWZj2VvI4P05UD47QlXE
 vRBtXmcP5249U5tFVd6x4wRY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7a0f87b9b4e8eb70;
	Sun, 20 Dec 2026 14:14:53 +0000
X-Mizu-Trace-ID: 7a0f87b9b4e8eb70
X-Migadu-Flow: FLOW_OUT
Message-ID: <ca082511-b1c4-4e31-ad62-132b06e70466@linux.dev>
Date: Sun, 20 Dec 2026 14:14:51 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ptp: ocp: initialize system timestamp clock ID
To: Jianqiang Zou <jq.zou@outlook.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Bin Yu <byu@xidian.edu.cn>, Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Xuan Tang <26031212449@stu.xidian.edu.cn>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <TYCPR01MB116074E6255BBF4068168903D895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <TYCPR01MB116074E6255BBF4068168903D895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 20/12/2026 03:43, Jianqiang Zou wrote:
> From: Jianqiang Zou <jq.zou@outlook.com>
> 
> ptp_ocp_signal_set() uses only the PHC timestamp and should not collect
> system timestamps. ptp_ocp_summary_show(), however, reads the pre/post
> system timestamps and therefore needs an initialized clockid.
> 
> Pass NULL in signal setup and select CLOCK_REALTIME for the summary
> snapshots. This prevents either path from sending an uninitialized
> clockid to ktime_get_snapshot_id().
> 
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
> Signed-off-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
> Co-developed-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
> Signed-off-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
> Signed-off-by: Jianqiang Zou <jq.zou@outlook.com>

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
