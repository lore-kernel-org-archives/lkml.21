Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845369;
	b=itpOijZQcitbaA6trx31JfU2XIfWJNi/LToA7kMRYRp7WLQkXJdwFe9DtVZVF+g5oRgL
	 BHWtZSBwXlg/koa1V9+S4QAe2O9gY4w7Qg7qsyDjllzS2+yTyVUkG4giq/m2AAuIVJ+ZW
	 igSmDT7S2wkvmFcJkhOjUccoGIuTlsq2EYWG3SeUIV/aMmbAGgaRxnsPvu8lWoXPq82Fj
	 dLnW61FRIXOeTXxJuBjOJvOymQQp8nWJd771m/XNCCNI25cuWgaIoKqoMepLUTPmsBAn9
	 I8sKTDsQ/Z5zpMjDPwyJxBYaAqH65hVrriOqFmq9T5KC2SeTqARkkkvmJZxN7ggUBNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845369;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=HFFFdsVhcvcUocVWtfzj0T9tKOk4FrIRyPTkUhnz4kY=;
	b=uVKiOxdm8HuZvrfkvh00od3QEen90uoRT/XQpbovwalsCUTdj4zFj9Vc/6eNqlvNXNJp
	 46/Ez4ZLiLzikd1vx7ARNay3NReM2TYbAH4dNBkiXjFiqKMBiPGMDt4IJZpYIrzbOJwmm
	 BYfEZTCsdgPk07cN/sByydjCiD1j9GY9dOpd1Q60JZWIs71/sAxJoSNeg37uSOdJYi2r/
	 b5cfdxiIyqHnLIHTMn62WiN6s1B3gg6ZUjtfW5w01lxtdpJpqNFtVdRuCmVI8WIfU7Qv/
	 e0elaVKW01iEeTY7ulnGQfvYSUQXhFOxBLLLiWpoOhEwlabZe4/3UBqKDXWh588Oovw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+fgY6YM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97156606A31D;
	Wed,  9 Dec 2026 19:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+fgY6YM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 021521F0092B;
	Wed,  9 Dec 2026 19:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845369;
	bh=HFFFdsVhcvcUocVWtfzj0T9tKOk4FrIRyPTkUhnz4kY=;
	h=Date:From:To:Cc:Subject;
	b=H+fgY6YM90mPo4xvzYptdG1c5QYsbbiTR1/w2PB9FVN2mPkef7CBjn8EngYmzI59Q
	 EZRfojnFtV0Ht+mjVQva+ZVzhMNn7pwu7nT6CASiMfERoGwSOlfX71/m4fvZDSYyyC
	 ECKJLcVQNcbGhTL2mio7wwWGJ3D5HUHMV/hYltxI+8Y3mmJ6BTyVd41jbhMowPnnW8
	 D3/SJ4JU3w0sFoXtzXJzwKjPb6Tmqf1m58HDrvCNKmDULTcUWNWoVMzqJBowjYKpma
	 bI4h3CLJEyfwSBZtu4O6LfwnVm/OJrVUNF9agefzsCkwREgrxksOhVy6S9Qfeti35B
	 gJAphyT3l9rSQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 6F758780043;
	Wed,  9 Dec 2026 14:42:48 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 14:42:48 -0500
X-ME-Sender: <xms:OK8ZayhHZyit1Cl2lOi3u4CUKxcNtO__s8Kh4R8dCPstd7zx7ab7Mw>
    <xme:OK8Za90PViLeB4jmpJj268My5vadEx8nLghVabPRKEtI2jy75fhZ041A4zrVWX73P
    AyVeFKhAttubkGkBjoa974kXMw76EgG4b2GV-zkG89D86RnpmpCwFVg>
X-ME-Proxy-Cause: dmFkZTGxGY4FRZ+61cHwDxWBfslBjnOhnPfdu/v9dofixYUsgEwizdxa29dgH3IXkd3xeu
    WfQTVumRoxRGU5hQ+zzcjvc4N+nSPa4sPRDDTeQi9iBmXCEBZ6vDX4t1ofWhmHlrB1UuJU
    GtWi+2IHd7g9GTsH0B3FI4xIpH1HQ6HNbvrLep3ZY9oB1NXIMEaZLXmQ1rPyClqNkrUUYb
    FTzs+Y7yt510UkxRjnGr+TJrWLpZYgol1FrZNKqLOrG5u0XGE9gbjlS2VpAWPXwRcPuI8Q
    3XWEESqKW89FYzVzMfmoOvGSCiHhZbdzlpxSjpGPtR/z0EzBAB1ZEkchwSM1PzgYDf1rrC
    PqRImIqKVYf9Yim6/eRdvKTKifuAyNMzMdF9G7rMH1d4C9SBD32KDsv9TGNAHk11ky6WvI
    dysZSbuCt0H3K8c6CcEoSYQcMBNZ6FZ28oUt3CDRBcAzkmIIySWyYTWSytn9A0hi+pYHOG
    SRa2FNrksTWUFdrsve7wyoDB4q9yMSNYUS0ruXy2xsHwCe+vS1gkTliBk5Tr9NlVvHEQQ9
    qk3T3ede6gh70soxH2mw/8VtFK0UgvC+mRFZQfRjy47k7/B3nsbfYsKIGPFn7fO72sTbzC
    HHbABifmYWq3q89idDJPrZuGLN37ReEsOYa3iBqbi6E3Z8hXdvChU3TkVQ5g
X-ME-Proxy: <xmx:OK8Za1MuLcUX-1mD8Ge7n187VFCBEGGZuboE5PkSt2B1HDyX_d7Yag>
    <xmx:OK8Za3JmKgq6Ri4XzpsD6Mm6fXhmxABQeYHAZ17GABnm5zcDL4nZ0Q>
    <xmx:OK8Za291YXazhgeeoew32hTrFow2XH8TUOp3H0vHzZHqxWsVo63dRQ>
    <xmx:OK8Za7HzpUMjpbXDMW502FAEi346oTVQ_UZazAwYSTjDJrlRj-lTMA>
    <xmx:OK8Za54FdD43UVj-wPhSgOnvuv7fgug6d49OnOusze2zAqEiqYMW4v9B>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 18408F60088; Wed,  9 Dec 2026 14:42:48 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Af4hSbEc9BCR
Date: Wed, 09 Dec 2026 14:42:27 -0500
From: "Chris Mason" <mason@kernel.org>
To: john.fastabend@gmail.com, kuba@kernel.org, sd@queasysnail.net,
 netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org,
 "Rishikesh Jethwani" <rjethwani@purestorage.com>,
 linux-kernel@vger.kernel.org
Message-Id: <20261209193735.17030-1-mason@kernel.org>
Subject: [PATCH net] tls: fix length underflow in tls_enc_record()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The software fallback for TLS offload can panic the host if a record is
too short for its IV and tag.

tls_enc_record() subtracts their sizes from the record length without
checking that they fit.  A length of 20, for example, becomes 65532, and
the cipher runs past the end of the packet.  Lengths that are too long
are already trimmed to the packet.

TLS never builds a record that short.  But if a send() from before TLS is
still under way, its data can end up between the records, and be mistaken
for one.

The fix used here is to drop packets whose record is too short.

Found by LLM code inspection, and confirmed with LLM generated
reproducers, which use a module that emulates TLS offload on veth.  Fixed
by LLM, and tested with the reproducers and existing kernel selftests.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This also applies on top of Rishikesh's TLS offload series:
https://lore.kernel.org/all/20261209030310.1207320-1-rjethwani@purestorage.com/

 net/tls/tls_device_fallback.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index b547027cc879f..49fd9075d235e 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -66,6 +66,8 @@ static int tls_enc_record(struct aead_request *aead_req,
 		return 0;
 
 	len = buf[4] | (buf[3] << 8);
+	if (len < cipher_desc->iv + cipher_desc->tag)
+		return -EINVAL;
 	len -= cipher_desc->iv;
 
 	tls_make_aad(aad, len - cipher_desc->tag, (char *)&rcd_sn, buf[0], prot);

base-commit: 39920e20d7e3adea0ae70955bd7984d7f54c9c16
