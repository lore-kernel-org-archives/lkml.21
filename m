Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390473;
	b=fYJazz28b04bx3ctkM4i1fpLQnRyoP8OXg99iQBk/b7+G+/fDk0ZgdLyCbZKg0PM1qvm
	 Phgq8rU1ipX7TNlEr+tbpWXn/5YfyNTIeaumzFSQm4nofeP4MZ3MUIroUapJGF5oc2T5x
	 BTo1vPywYMG54KMGtFfR48yIx7A3jtHWgUbyA7ZXTvu3PunqxQUKNsZbvy50oxiLRqVIy
	 qLoMCPcJwX03qsnXXQCFsyU7XUeqq/FiKmRbInDpmv1EhZMRp16qmhPwAMdQpuYeIl3Qg
	 NHYKxIY8q3BSA6maAso9G0tds5L7J09uHVAv/zeFXgVkrnkbFjmjOM+mRF0vu6PmcQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390473;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ppdH56PvWv2R+9J3Aav6TuhIzXW9liRGxqDUL7GWJB8=;
	b=Rq6gVUcghkwcmHv/rn2s/QWOCR/ZguHELVMxGvne6bV/PVX9GpEc81qgWmVAfFEaULmI
	 3iKv1MnU07Rhhfj485LryDXwB+xZnmNs4CTTRjwanU5ZQX/VdCRA6voPIzvJ/RGCHFgKs
	 2isUtLytUpgLLbNRriiGZo+HPDFoB7Zp2hIfdIWTd+yyMuWXbELGSMWnPyBY948CUGLVO
	 gbeAaFxhJE6O/YDhEFV0cwoUf0u+FWx9qMu/crc0iA0XT6dxqaP6jhXbbg/luSK2Qs5qX
	 DtfgQJUqd5Jt3+n33SIcxM/+8TWknDMcoF4+iJ1GtxCJbMbF9p14KhTQJn7QcS4lXXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mzNKuyiW;
	arc=none smtp.remote-ip=95.215.58.201
Received: from mta1.migadu.com (out-201.mta1.migadu.com [95.215.58.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A707D606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A707D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mzNKuyiW
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hcjVS6DoqVY1/9yJjg8jHErsJFujIR1VGb4GCKwyIMc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796390470; v=1; x=1796995270;
 b=mzNKuyiWX3RgPZO0gm+Tc8z5cZU3AJPRWCHqBgSg/HlYSyU16zng0sP8VnwIxX2NbiEf51gS
 F6pvTfcgsPZjoi0MBC25tT+bRfIlQa+KtteSMu4N5EGpX4gJpuvMJ9cZsoBPMfqWa3IfTIuGEmI
 ksBQtFmT6NitiKjuksC9uE0M=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 65e0e7e014a003e8;
	Fri, 04 Dec 2026 13:21:09 +0000
X-Mizu-Trace-ID: 65e0e7e014a003e8
X-Migadu-Flow: FLOW_OUT
Date: Fri, 04 Dec 2026 14:21:07 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Mehmet Fide <mehmet.fide@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: Bitterblue Smith <rtl8821cerfe2@gmail.com>, linux-wireless@vger.kernel.org,
 linux-kernel@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v18_2/3=5D_wifi=3A_rt?=
 =?US-ASCII?Q?w88=3A_support_channel_switch_in_AP_mode?=
In-Reply-To: <375954c09225a65cd54ba5eb50de6a9eef66cadd@linux.dev>
References: <20261204092347.2233531-1-mehmet.fide@gmail.com> <20261204092347.2233531-3-mehmet.fide@gmail.com> <375954c09225a65cd54ba5eb50de6a9eef66cadd@linux.dev>
Message-ID: <7C8E1197-C536-4775-A083-380A4F5956B9@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 4, 2026 2:07:19 PM GMT+01:00, Luka Gejak <luka.gejak@linux.dev>
wrote:
>December 4, 2026 at 10:23 AM, "Mehmet Fide" <mehmet.fide@gmail.com> wrote:
>> 
>> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>> 
>> The firmware repeats the beacon of the first reserved page, so the
>> driver has to count a channel switch down itself. Do it in a delayed
>> work that downloads the page once per beacon interval, set
>> WIPHY_FLAG_HAS_CHANNEL_SWITCH, and calibrate after the channel change.
>> An AP refuses a switch while a second interface is up.
>> 
>> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
>> ---
>> 
>
>Looks good to me,
>
>Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
>
>Best regards,
>Luka Gejak
Please ignore the duplicate email. My internet cut out while it was
sending so my email client sent it again.

Best regards,
Luka Gejak
