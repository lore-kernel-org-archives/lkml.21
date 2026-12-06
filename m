Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586660;
	b=cR19fi7ktBsou18w6qLFq/foy5hk7vpRSaMotNAXzJHGpErpv+Vz5kwiRs0cVmWZqU99
	 VCfVnH9PlvE45WbSScV7RjUm8AUkmRI0kfmBE3svjB3rGMsgkfEMdnOGUY3R/g+2SX+ur
	 WMUuIctUKtVXc82WKgmkwvZyC8S/fYiA8VikaMIKtgliHFEvT6V6NexsTQffjplv6SRY9
	 w92JZ4xY2MqtmVtkpeiFBaBqC8MXn8sl3IXfhnYfd2fVJRpiMJpGSOpPmLQELpSRYu1lh
	 DgPDBwPGOoT7Kz5ZgQwRMW7TxIogemI3sWk2KXsoZhgStXjmUwYSq0/6hVZFyLj4D6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586660;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=SDePSZ/9QOfh0OVZE8QQxTsIvdf4ZlBSRbs/scYtSAs=;
	b=QiPEXC8ijCmcSjM7YYvFpru+Kp3t7E/i44uKBv0uO1O/aPsVg8RYp3tKwzFTmcZu93gh
	 DiEXSgBJWMmIRg6doh0boPO+prn3HoSEVOn7arxV6NT+O/ggpk/Dsm483pF5DdU+a4SsE
	 Mme5QarB7nuiA3OAJhTSsb31yhjhGWxDwctqjgIHtlPY1v1gr8FtYrmAH20gUTi9iyS3e
	 FLkSkN9cA9wK5yZb2paqyJmFt7M511AlWRQsvnUb2/Ht0lOkw5iLjtyqoE9ALK9JqwARh
	 g2960DBEjG4oqJtnMgAM+R/uPLOrVFJm/l/4Qo6gAuGyTHE1RS8rFv6SNGedF7kz3xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=tV6a2Lhb;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB73606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=tV6a2Lhb
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4044FA0701;
	Sun,  6 Dec 2026 19:50:52 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id 6A77632;
	Sun,  6 Dec 2026 19:50:50 +0000 (UTC)
Date: Sun, 6 Dec 2026 14:50:49 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>, David Carlier
 <devnexen@gmail.com>
Subject: Re: [for-linus][PATCH 0/4] tracing: Fixes for v7.5
Message-ID: <20261206145049.7f027677@gandalf.local.home>
In-Reply-To: <20261206194313.417562191@kernel.org>
References: <20261206194313.417562191@kernel.org>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 6A77632
X-Stat-Signature: dd7e8o1psfkb7tn3htxgfuxhf9kxort1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18M1/5AZEEQcUjKcXleLvfG6uSFdKW4tPE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=SDePSZ/9QOfh0OVZE8QQxTsIvdf4ZlBSRbs/scYtSAs=; b=tV6a2Lhbc/JOvhSBvkMDyCn6VUF+9CZZ+CILvEynMa3kZA4UWJ/o/kiVfpI/F4Dl1ORlvKXGGJFE017Q9ItyoPQhirULw5bBQMdwYD9jsO80QiySiBpGoealCyvXP2SeZcYR50EQs6kZCtD40cRgftquXr2uB6zh2S5r7JUQsuo=
X-HE-Tag: 1796586650-106619
X-HE-Meta: U2FsdGVkX1/T74miVCuWUBJ0DXXsPCc2dwG0++nNSS2/ComKjMRVrxZCSfS5p2s4FscdyEgcovNigQ3ftg7Qn9B3EOAppysx6S4cikg8n8aHa8fiAq3p14V2LcjY1rZkwmvIMd+VtsmSqsV413JfKGsxMtHrn9JgoN2RhzWY6wBAqxUlD4mIbjTR4Mt1FV7VzKTbWRvBkvIirBdhj+yMFdErywY3vu2gL2izi2Zz9VffWHtAdhkjU65CIRL4cmtHdHX3rahPZpHaoMljicM6t8VTB6+FcWxL/Wt9Dn79wK2xfVd+M+GUmQxY3dHXWQ57HdY0BctoAtBT2+i5ZGHtaxSimEA9Dtk/cVNxDxPqk2zu6VJCx8MCZQ==

On Sun, 06 Dec 2026 14:43:13 -0500
Steven Rostedt <rostedt@kernel.org> wrote:

> More tracing fixes for v7.5:
> 

Oops, I meant fixes for 7.4. This was against v7.4-rc5 so my mind saw that
'5' and made it v7.5 :-p

-- Steve
