Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.208.142.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974565;
	b=QlZXxN9Q5sztNVO5OVnbyozVP+1Sx0zm1CeQbZXZCd//HLjNUsnU+fSKUiOOHpmfkTVO
	 m4fYmHhuS/yUjFDyqz9HjQeLvfEwvRv4DFXCGGqqQruGeNOQxSRNISzmP/jnKPVfzGip2
	 pSOD1bOrCZXnhCbG0n1vcrMZodkNBhkdmKONQyLG5Ln/BYCctplfPmijK0315V7/OONms
	 sdmFvEztedWY8lzijEnHW9c6QbYrqzwz+WGuKLBcXxLaTjBnV1hSMZjQKm10J6tsjYSi6
	 WCjH2jzXloQcdT/axMhatqgIr0lauCdQPG7QdpwdwOeugoNkakm9z6gToCJG6gecseg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974565;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Developer-Signature:X-Developer-Key;
	bh=CSzVzRwOzZirJRordqDO+tYsOBhWDdEw0rbSceNBZlA=;
	b=oSY7JJLViNMfTaq/PeXJbrYnGAlXrybqwWSFAD7xSBocw+8IuaImc4YzeoNDmGfCdEkL
	 UuVgwytc0R+ap4tKzylRK4Tb0k2PX10TB0LALQwvIM8LXAizX6M2ObYCeQZkKLJrCcUdr
	 dSmpjJoF9xTghItTqlYbTcV5UkkRivTh9wprW9sJf9knG/OX0MGRLWAHDLRU0xIp76vHk
	 JNGr97dhf8EYJgL2G9qAPuVb/E4Z4fYAB64jhjhotQ6ekKy2BLiiTsLgQMJZp94OQ6vcZ
	 myBpmYsDSeYOke2mOpqb2hf6vvyTnZwYvek4RKM3JYOoAxqe+E/1QCwE9r63Uj3WVRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelriot.com;
	spf=pass smtp.mailfrom=kernelriot.com;
	dkim=pass header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=RTi58i6a;
	arc=none smtp.remote-ip=74.208.142.49
Received: from mail.kernelriot.com (mail.kernelriot.com [74.208.142.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60257606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60257606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=RTi58i6a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernelriot.com;
	s=kr2026; t=1796974557;
	bh=gIPFhQOS2G3OOxVLtT+6lbnf5aBpndwHKyHj49/+O9Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:From;
	b=RTi58i6au5O1pixQzbn1JjOQucTDlnLOpTRxoSKQZxzmqK3ENEHW0XyVkFpdIPh9E
	 yvcOKMXW/3aokPmZYlrR6RsrHstBbbzTixsJwsRf714vblTb/QCXQeBRCMe1agpy7w
	 1TfsZpkD8/nkIIeFNw9gV4JNf6rqt3Mz7nocDh7rnjqp0EN4skbAHWjFYM/dNbv4k4
	 iCsNuXLjWcN0+nYfq20Wag/8V/XLinDmNbZBLUGVOV0MOl4/4tItb7Vch18cvd+Cdq
	 fGWIwzGTO29XHqr+7F6fwcyIXvGwbcS92gQeXckb8dn+Of8YhLe19NcCtYPn809jdI
	 WMJpIAiJLtNTA==
Received: by mail.kernelriot.com (Postfix, from userid 995)
	id D6ACC8D991; Fri, 11 Dec 2026 07:35:57 +0000 (UTC)
From: Magnus Leatti <magnusleatti@kernelriot.com>
To: Borislav Petkov <bp@alien8.de>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/microcode/intel: Add Broadwell-X to the old_microcode defines
Date: Fri, 11 Dec 2026 08:35:57 +0100
Message-ID: <20261211073511.149773-1-magnusleatti@kernelriot.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209193104.1251538-1-magnusleatti@kernelriot.com>
References: <20261209193104.1251538-1-magnusleatti@kernelriot.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=752;
 i=magnusleatti@kernelriot.com; h=from:subject:message-id;
 bh=gIPFhQOS2G3OOxVLtT+6lbnf5aBpndwHKyHj49/+O9Q=;
 b=owEBbQKS/ZANAwAKAcuwmeoEBWMmAcsmYgBrG6fdSD3+RRmlWhxd5Pb2+jOqIhi5NQv8cf2c1
 obOJjmRZICJAjMEAAEKAB0WIQSpvRh1Zlwbry2JERXLsJnqBAVjJgUCaxun3QAKCRDLsJnqBAVj
 JoKeD/9RfCYTuwXFKVHE5TZAj5cxrRguY6GQo1mYZQhj1TY+MFofw7bXSQzGhtpD75jUkrlLFEO
 cdtuPOUHYI3UC5gojq0vyaTl6pYdqM9OUWHc002Tw7hHeTfWdgnHEE2dd7puaeSo6GDrypZ55Tm
 zR2e+oMlseVzfWHv94voX2uU8Kbi2VXTwRZsSuaEdB1F7UhcuPDfygCpOWpGesf2iGq7HkJL0rk
 rER+HTvZEF/IKNeW4R3iHzC/Y3RV29WRH0h7rMG9QvQFpXuBkP2YOHQ93Qk9dNX4gQ/SuPWx1qQ
 QyB3ZPG5P9ByJHHPRCvQZxTATc7J6+KWYA+qVqQmH+BnPhoUm5uEHzVwJGwc9OcXZqiwt+vjjmA
 duSbej2/NneFZHef9Opd6KOUP9KP+6Wlr2KkcEH74WGl9zxMmNsOfLhIMirPmXL3z55UU6E6wDs
 lf95rZXeJyfvjnOxWRee8tfDyLJ3fopqUqagBWujYruSm0Z2UH9qaiEf5hllsjOF3tGhsUoFeSW
 UBIJY4LFWQDExUHGv9rR6Gl7GoOUvRiKcGCH+chn7t5vFrdKauwuK/m5rjKmhD3HVEDQf7e7da6
 RyOhizBe6N+LnH/gS6UOTSoUQJ7teBp8IPY0WQEnxvgyD5sO8LHyIdd5s/WqYccAtk8LRcWpyZh
 TgUhwAbY+VtYUug==
X-Developer-Key: i=magnusleatti@kernelriot.com; a=openpgp;
 fpr=A9BD1875665C1BAF2D891115CBB099EA04056326

On Wed, Dec 09, 2026 at 08:31:49PM +0100, Magnus Leatti wrote:
> VMs skip the check,
> so it's i3.metal and bare-metal boxes like mine where it matters.

BTW, I just tested on another box: Huawei XH620 V3 (BC21HGSB0), Xeon
E5-1620 v4, Insyde BIOS 3.99 (2018-06-11). BIOS leaves it on
0xb00002e, older than mine. Debian 13,
no intel-microcode package, nothing updates it.

Same microcode, 7.4-rc5 without and with this patch:

  without: "Model not found in latest microcode list", "Not affected"
  with:    "Running old microcode", "Vulnerable", taint S

mds, tsx_async_abort and mmio_stale_data say "no microcode" on both.

That makes two dies and two SKUs: HCC on mine (E5-2696 v4), LCC on
this one (E5-1620 v4).

Thanks,
Magnus
