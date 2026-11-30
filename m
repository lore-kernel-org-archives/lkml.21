Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073282;
	b=t3Ac7skOl+YwH4aI7BZwrxqg29KWg5i3ESKWLxBI8xrse5whdhfIzsF4BtKdtf4zvfRf
	 eFS/HEsTKbA38cXm0PYR1eS2jZGglYgrgqQTRKKPI+6zvf9SF2VYSyWZIEKVxYgWbXdZw
	 22yKjW2N77FXjWdvSiLk2Qit5q9lRvLNHtxt35QFkkFfNnVanJUTU3Vw/NW8GIWUjXMSe
	 3iBiR7XLlmgbZXDtI/TWubdHooQoFRoJxIKKwcBUj/vCZAFSr1rODuYcXsG664H94jPl6
	 VHqIKjJUNKXpZVNxmq1o/b3hxgC+faOXAcQrUoqynf/WPJRUB1IyXYjXMHstANGwPag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=pyhOF6oQXSOfJ+EB2rVsXaQY0A0CY7s7egXrDjHysgE=;
	b=M3pchW7jURVwEip1/YMcphZ6vu/fYcvaXmMh6NdiLnWNL+i9USECfcr/iXJnR21tEZrT
	 BXEABbn2rl9uior9cwfM3YwbWuxTpKnDVDNcU4U9adAgOmQi8uxPsgdhyshlgInbPA8CQ
	 oOGBhTbeJvTAu+pJxtzF03+k+suLR7QsLBdGhBnO38mrOMJH48xqpMFokCsxOnvl47it5
	 nSvrfTRMfZ5OhcVbnOBYPhJ4L1ZN/+h9Htd6j/vDadBicl6Wh+e6GYNIsBJcNE1A4XG8t
	 LxJV8vlZqEL/8ufxaW8qdARPNeE49LQkWZGQCg4ALABRWIqb7UtUhp23DEZOuIftsgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irY5r12s;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317F4606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irY5r12s
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8629c7cc36eso6222964a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073281; x=1796678081; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pyhOF6oQXSOfJ+EB2rVsXaQY0A0CY7s7egXrDjHysgE=;
        b=irY5r12sIy/Y0iH7dm7C5sXYcACdz97DMlqI/51j01gBzX5eg+iqD4yFV8VykNHQcq
         q5CORLqv3A42Jd9e9dp7/kddHWCPvWt/B1NNnQwSXzkIYRRrHBhY1zJko1j+5zxeSt8g
         KRM0UCqjXE5iiSYmcm8Snz6kdZepoPvtjit1qbY69+vBt38McctrfKnpXjDN2VlcT4Cr
         0E1ISNs0SbWYatX3pNCOMrVCaZqBfcnbYwJeepXWcwaLigCDRLy76kkoJ19l2kSN+15l
         9n1695LPRZAl/InFlzMmHKaYjihFN4KGpEW7bpeu7U4w3hkVpijUEWs11qpzdaX6NMIq
         S7Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073281; x=1796678081;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pyhOF6oQXSOfJ+EB2rVsXaQY0A0CY7s7egXrDjHysgE=;
        b=H/vqPPPQfMqJYIGajPQyuXUQGygpussYXEim54WZ76NJRugA0qshTxFhByALLwg2xv
         A+Z9AQDLtXA3SvpLwdITTjssSKys3Cp6Kd3brNQDH+2r4J+mx8sUWcBfAxqoxZqGLfBR
         09/HNeUnOj5v5P8OZRJDX9mkaRS/iOEzUd1mQlyXmHwjBBQwZerdNfHHZcetX6plXK9w
         KHiVPdGJGVT5TFfJJhKNV1vG6YSQfBcXpZ8RiKCLsKsIWo5IUu+t6yv0ZKkJnzsgu2gi
         E7slxDMlr+SWMHNmaXkD+nlu/wnNt0OaLAAIDH7ADKF8vaSQD/iIOxh2TsybXsIQ1oVx
         hDSA==
X-Gm-Message-State: APuU4Z8iIYMu79FqA9sOagozag2VdbyUvH7jrPKN4nosIgwZgP5TBPHl
	SU7X2ljJFmr0YGh1sKYB8chyBB8a3rwYnABKQIQ5t+KERPs8PJc6s7V2
X-Gm-Gg: AZFdTZeATqqCfJvRxMOWkjkRlIom3Hs5wgXibPFuWEGpF27DTLwk4yNIfK1KiXVXK5C
	uul/8Fv37mRIqxYoCNgW/rgrBaFuPlihm4uMH1TPjMOILwgtB6E0rVKedN1zbN77a8oVcg7rr3X
	uWy+VY+t7KvvbZOI9pR3xrZ53lyyk7sFUSaPzyUi1lG6I/OB1YUM3rI1HRwVm57xJrfwzydm467
	S0zIU1rEksCVEg2Cy7UHjO4R5CpBIf5u+sLJrf1mcgsM5Y0lBZ3iaBtWOjUBM48xh4SjZI9AzDh
	t2kL7NnNfgF+c1bqjKqV0df4Ext99U4x6CjTyulDTj/llErbM+ezf8o3uZzRW5R/aXaEocHIN9n
	TQBpa0cqPfEFNe8XZ8+YT7YAd9/zR7mJSUWdDB3CkgmSdgNlSD3qxO5HPPFqdSOo7BIgn09fcy8
	E4LZGLnk5YFrkzmuEaBCHA+h08nTTm3529VIMvOg2vliMXfCvN43XxwUbND71zHZ2yRkrOV+wUu
	72T160UtgDn84JzCxa6TGNWnopihACo7YNA/joVuZmazN0vKRJ78v+FTHskS+p0JO9K6pHsqmTv
	0X/cldHSjYBTtp2LdECXb/jnBjpz+LVESpRrAIyihzjZdKY1XeZlmVhEUQHdF19a0dql8MqpzI0
	YC/jGBx8aDto/0kaCbwuVI7LCFKAo/Y7+KTYKa4yeKbsWZUZRXeHOBf+ERdKuS5IiqJtWJAv9/u
	AU12fDADpcCDASNb5rmtniStfucPn779/HZ+lcVsbAuTsJlYVqxDiGCQ==
X-Received: by 2002:a05:6830:84d4:20b0:863:a0e2:399b with SMTP id 46e09a7af769-863a0e23cd7mr6745396a34.8.1796073280989;
        Mon, 30 Nov 2026 13:14:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168c1bc5sm23341935a34.6.2026.11.30.13.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:14:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 30 Nov 2026 14:14:36 -0700
Subject: [PATCH v2] nvmem: layouts: onie-tlv: validate the base MAC address
 length
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-submit-nvmem-onie-mac-length-v1-v2-1-f561e5b1dbe6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PQW6EMAxFr4Kyrskk1VDKau5RzSIJJrglCU0Cm
 mrE3RugB6jkzZO//rOfLGEkTKyrniziSomCLyBfKmZG5S0C9YWZvMhGCPEGadGOMvjVoYPgCcE
 pAxN6m0dYBSgx9JcWpRbtlZWWOeJAj8PwcT+5VHyiyXvtXyLi91LU+YwxrRJCjohdNeY8p45zS
 7n+wuhxqkO0fF40T8bxifzy4Odiz/AUyRM/rqsLV0OIcPp3+Ugph/hzfLuKw/Xvx8oIwKZ/vb7
 rVraNvFmnaKpNcOy+bdsvHcmAAksBAAA=
X-Change-ID: 20261117-submit-nvmem-onie-mac-length-v1-a1fd08e2b185
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The ONIE base MAC address field is six bytes, but the layout accepts
any length from the TLV. Its read callback calls eth_addr_add(), which
always accesses six bytes, even if the cell is shorter.

Check the declared field length before registering the cell. The read
callback gets the transfer length rounded up to the provider's word
size, which can be larger than a valid six-byte address. Skip a
malformed MAC field and continue registering the other cells.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v2:
- Drop the Fixes and stable Cc trailers, following Miquèl's review.
- Add Miquèl's Reviewed-by tag.
- Link to v1: https://patch.msgid.link/20261117-submit-nvmem-onie-mac-length-v1-v1-1-e6d359b82862@gmail.com
---
 drivers/nvmem/layouts/onie-tlv.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nvmem/layouts/onie-tlv.c b/drivers/nvmem/layouts/onie-tlv.c
index 4da3a704388e..85562fc6b06f 100644
--- a/drivers/nvmem/layouts/onie-tlv.c
+++ b/drivers/nvmem/layouts/onie-tlv.c
@@ -30,9 +30,9 @@ struct onie_tlv {
 	u8 len;
 } __packed;
 
-static const char *onie_tlv_cell_name(u8 type)
+static const char *onie_tlv_cell_name(const struct onie_tlv *tlv)
 {
-	switch (type) {
+	switch (tlv->type) {
 	case 0x21:
 		return "product-name";
 	case 0x22:
@@ -40,7 +40,7 @@ static const char *onie_tlv_cell_name(u8 type)
 	case 0x23:
 		return "serial-number";
 	case 0x24:
-		return "mac-address";
+		return tlv->len == ETH_ALEN ? "mac-address" : NULL;
 	case 0x25:
 		return "manufacture-date";
 	case 0x26:
@@ -117,7 +117,7 @@ static int onie_tlv_add_cells(struct device *dev, struct nvmem_device *nvmem,
 			break;
 		}
 
-		cell.name = onie_tlv_cell_name(tlv.type);
+		cell.name = onie_tlv_cell_name(&tlv);
 		if (!cell.name)
 			goto next;
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-fixes
change-id: 20261117-submit-nvmem-onie-mac-length-v1-a1fd08e2b185

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

