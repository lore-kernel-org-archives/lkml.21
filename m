Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.199.85.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257030;
	b=Gf5soDKblnKfoLHb22v8BJIn/UBObVT5KAp/ektFGpur2heskCY0tUmuUf/2MALXqBvb
	 7nX/F+jJnEc3pHEGViZ07JyyQpFM8lyOCL3Mlw8+CGB4SuJV2+NDxtptKuKf/iYRs+w9T
	 Bmpv7OSCnyw1fMp8FrC1j6NuXR9YWqvasSR5/1ZGllCIhmjNTVJhOovd1c0MIoFU/xap6
	 E9B5KghWIw7h4JlyvijVbSRjOR+pU34N7dXK280i3C2yDAYuDZVADu/6zRT18XLICZPWs
	 7ES2OK806y4IidbZmWNaqX9YzqiqHFOQ76rQTM2irgeGt+VVky14ySyh3UNyXVuP5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257030;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=6z+b802Bf4Tfv479IVh0m7JrfD56jcZrwWhAAJyJGlc=;
	b=ZKeVE3nwyxRqCOAw2Kf4So+P9saSvbKvwSIWntlM7TsHEOx+1haQPqm8v8hTM3j3x0lj
	 GY+LszAU+aprrI/bBjJdwXX0n7m8sL5wsjEHfC+f+q5bzO52ClkvHhPOIDTFb3kqcN67z
	 lxJyxWvYUVmnJ0f3YMuEiX7WMAuV14J6GQTI+ysrJNrcdqeuSOoyKs+saB5/8ahlz8rUP
	 QE/nNS/C+ZQudFulnZwPxeWCNw196sqI147lUPOsMCslFI1eTmg+IDPSW3Ba5YAOWraIu
	 EifA2m8jpkoovMraMyNFdj3aPGEtfvBFqCAdMbIHyat0RoIhzE0SJOritmHV3CA/AUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fc-seminar-online.jp;
	spf=pass smtp.mailfrom=blh4.eipalloc-0d9c0134d18a47e68.mailmsg.net;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=m3Sd+sCL;
	arc=none smtp.remote-ip=52.199.85.240
Received: from blh4.eipalloc-0d9c0134d18a47e68.mailmsg.net (blh4.eipalloc-0d9c0134d18a47e68.mailmsg.net [52.199.85.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39557606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39557606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fc-seminar-online.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4.eipalloc-0d9c0134d18a47e68.mailmsg.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=m3Sd+sCL
Received: by blh4.eipalloc-0d9c0134d18a47e68.mailmsg.net (ESMTPstandard, from userid 0)
	id 4jfwDH2Zpqz1g; Thu,  3 Dec 2026 00:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=trust.mailmsg.net;
 h=Content-Type: Date: Message-ID: Subject: To: From: List-Unsubscribe:
 List-Unsubscribe-Post: MIME-Version: Content-Transfer-Encoding: from:
 sender: sender: reply-to: reply-to: subject: date: message-id: to: cc: cc:
 bcc: bcc: mime-version: content-type: content-transfer-encoding:
 content-id: content-id: content-description: content-description:
 resent-date: resent-date: resent-from: resent-from: resent-sender:
 resent-sender: resent-to: resent-to: resent-cc: resent-cc:
 resent-message-id: resent-message-id: in-reply-to: in-reply-to:
 references: references: list-id: list-id: list-help: list-help:
 list-unsubscribe: list-unsubscribe-post: list-subscribe: list-subscribe:
 list-post: list-post: list-owner: list-owner: list-archive: list-archive;
 q=dns/txt; s=tps-dkim; t=1796256311; x=1796285111;
 bh=6z+b802Bf4Tfv479IVh0m7JrfD56jcZrwWhAAJyJGlc=;
 b=m3Sd+sCL1EcFJ4rNvVoY3NmHuUF62md7G9Derr4GuyLU1AUmap9T3kxBiSbCrOurTwtUN6N1C
 S1/XhYTstVutO0KeMvWkDeHs/jfkTWMxcsyvpVkCFB6mG4qL8qQ3fCLf/ZnCYi41WKCzIVUUhFE
 K+ph3+P6CmbvlGKnObqSpowNT9eszl8ZacFuvQ+C6j7pq6pXFuov346zI7UkSXf5n80L15YUBzE
 hkKNDh1zvPgstNZYBCY+ZXTFSoGk+dqBq87OAGQbES32OIPfOogIMwdX36NxQOEdLiqJUnL4697
 KtWgK6xpe+lKIj0xlNYNSM7+lrH+LW69bAhIwqOiMlYg==
Content-Transfer-Encoding: base64
X-Listid: Publication-36896253b911413c89e97f1659583260
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth:
 deeu72eccnfbc8bfc0e18b0160070aa831bxd1444e54eb42i561c147l-ca06a116e637
From: =?UTF-8?B?5bCx5Yq056e76KGM5pSv5o+05LqL5qWtIOiqrA==?=
 =?UTF-8?B?5piO5Lya?= <info@fc-seminar-online.jp>
To: linux-kernel@vger.kernel.org
Subject: =?UTF-8?B?6Zqc5a6z6ICF44Gu5bCx5Yq044KS5pSv5o+044CC?=
 =?UTF-8?B?5paw6KaP6ZaL5qWt44OR44O844OI44OK44O85Yuf?= =?UTF-8?B?6ZuG?=
Message-ID: <2XX1UC5a2rRl2fjLvqrEdg-1796256190676@fc-seminar-online.jp>
Date: Thu, 03 Dec 2026 00:03:10 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgOW6leWgheOBhOekvuS8mumcgOimgeOBqOOAgeWFrOeahOe1puS7mOOBq+WfuuOBpeOB
jwrjgIDlronlrprnmoTlj47nm4rjg6Ljg4fjg6vjgpLjgoLjgaQK44CACuOAgOWOmuWKtOecgeio
seiqjeWPryDjgIzlsLHlirTnp7vooYzmlK/mj7TjgI3kuovmpa3jga4K44CA5paw6KaP6ZaL5qWt
44OR44O844OI44OK44O844KS5Yuf6ZuG44GX44Gm44GE44G+44GZ44CCCuOAgArjgIAK44CA4peH
77yR44Ko44Oq44Ki77yR5LyB5qWt5qeY6ZmQ5a6a44Gu44Ko44Oq44Ki44OR44O844OI44OK44O8
5Yi244Go44Gq44KK44G+44GZ4peHCgrjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDj
gJzli5/pm4bjgqjjg6rjgqLjgJwK44CA44CA44CA5YyX5rW36YGT77yP6Z2S5qOu55yM77yP5bKp
5omL55yM77yP5a6u5Z+O55yM77yP56eL55Sw55yM77yP5bGx5b2i55yM77yP56aP5bO255yMCuOA
gOOAgOOAgOiMqOWfjuecjO+8j+agg+acqOecjO+8j+e+pOmmrOecjO+8j+WfvOeOieecjO+8j+WN
g+iRieecjO+8j+adseS6rOmDve+8j+elnuWliOW3nQoK44CA44CA44CA5paw5r2f55yM77yP5a+M
5bGx55yM77yP55+z5bed55yM77yP56aP5LqV55yM77yP5bGx5qKo55yM77yP6ZW36YeO55yM77yP
6Z2Z5bKh55yM77yP5oSb55+l55yMCgrjgIDjgIDjgIDkuInph43nnIzvvI/mu4vos4DnnIzvvI/k
uqzpg73lupzvvI/lpKfpmKrlupzvvI/lhbXluqvnnIzvvI/lkozmrYzlsbEK44CA44CA44CA6bOl
5Y+W55yM77yP5bO25qC555yM77yP5bKh5bGx55yM77yP5bqD5bO255yM77yP5bGx5Y+j55yMCgrj
gIDjgIDjgIDlvrPls7bnnIzvvI/pppnlt53nnIzvvI/mhJvlqpvnnIzvvI/pq5jnn6XnnIwK44CA
44CA44CA56aP5bKh55yM77yP5L2Q6LOA55yM77yP6ZW35bSO55yM77yP54aK5pys55yM77yP5aSn
5YiG55yM77yP5a6u5bSO55yM77yP6bm/5YWQ5bO277yP5rKW57iE55yMCuOAgArilI/ilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIEK4pSDIOWOmuWKtOecgeioseiqjeWPr+S6i+alreOAgO+8oDEy
LzExKOmHkSkgWm9vbemWi+WCrArilJfilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEK44CACuOA
gOOAgOOAgOOAgOOAgCAgICDiiJLjgIDvvJHjgqjjg6rjgqLvvJHkvIHmpa0g6ZmQ5a6a44CA4oiS
CuOAgArjgIDjgIDjgIDjgIDjgIDjgIDlpKfkurrjga7nmbrpgZTpmpzlrrPjga7lg43jgY/jgpLm
lK/mj7TjgZnjgosK44CAIOWwseWKtOenu+ihjOaUr+aPtOS6i+alreOAjOODh+OCo+ODvOOCreOD
o+ODquOCoiBJVOOCqOOCreOCueODkeODvOODiOOAjQrjgIAK44CA44CA44CA44CA44CA44CAIOaW
sOimj+mWi+alreODkeODvOODiOODiuODvOWLn+mbhuiqrOaYjuS8mgrjgIDjgIDjgIDjgIDjgIBo
dHRwczovL2RlY29ib2NvLWZjLmpwL2RjYXJlZXItaXQvCgrjgIDjgIDjgIDjgIDjgIDjgIDjgIDj
gIAg44CA44CA4oCVIOaPkOS+myDigJUK44CA44CA44CA44CA44CA44CAIOOAgOODh+OCs+ODnOOC
s+ODmeODvOOCueagquW8j+S8muekvgrjgIAKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQrjgIAK44CACuOAgOOBhOOBpOOCguOBiuS4luip
seOBq+OBquOCiuOBvuOBmeOAggrjgIDjgIAK44CA5Y6a5Yq055yB6KqN5Y+v44Gu44CM5bCx5Yq0
56e76KGM5pSv5o+05LqL5qWt44CN44GuCuOAgOaWsOimj+mWi+alreODkeODvOODiOODiuODvOOC
kuWLn+mbhuOBmeOCiwrjgIAK44CA44Kq44Oz44Op44Kk44Oz6Kqs5piO5Lya44Gu44GU5qGI5YaF
44Gr44Gk44GN44GU6YCj57Wh5beu44GX5LiK44GS44G+44GX44Gf44CCCuOAgArjgIAK44CA5pys
5LqL5qWt44Gv44CB5YWs55qE57Wm5LuY44Gr5Z+644Gl44GP5a6J5a6a55qE44Gq5Y+O55uK44Oi
44OH44Or44GoCuOAgOekvuS8mumcgOimgeOBruaLoeWkp+OBqOWItuW6puOBruaUr+OBiOOBq+OC
iOOCiuOAgQrjgIDmma/msJflpInli5Xjga7lvbHpn7/jgpLlj5fjgZHjgavjgY/jgYTjgajjgZXj
gozjgabjgYTjgb7jgZnjgIIK44CACuOAgArjgIDnibnliKXjgarmpa3nlYzntYzpqJPjga/kuI3o
poHjgafjgIHmnKrntYzpqJPjgYvjgonjgafjgoLlronlv4PjgZfjgaYK44CA44K544K/44O844OI
44GE44Gf44Gg44GR44KL44K144Od44O844OI5L2T5Yi244KS44GU55So5oSP44GX44Gm44GK44KK
44G+44GZ44CCCgrjgIDoqbPntLDjga/jgZPjgaHjgonvvJ7jgIBodHRwczovL2RlY29ib2NvLWZj
LmpwL2RjYXJlZXItaXQvCuOAgArjgIAK44CA5Lit6ZW35pyf44Gn6IWw44KS5o2u44GI44Gm5Y+W
44KK57WE44KB44KL44CB5paw44Gf44Gq44OT44K444ON44K544KS44GK5o6i44GX44Gu5pa544Gv
CuOAgOOBnOOBsuOBk+OBruapn+S8muOBq+OCquODs+ODqeOCpOODs+iqrOaYjuS8muOCkuOBlOim
luiBtOOBj+OBoOOBleOBhOOAggrjgIAK4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSBCuOAgOWwseWKtOenu+ihjOaUr+aPtOS6i+alreOAgEZD6Kqs5piO5Lya5LqL5YuZ5bGACuOA
gOmbu+ipse+8mjAxMjAtODg5LTg1OQrjgIDkvY/miYDvvJrmnbHkuqzpg73kuK3lpK7ljLrpioDl
uqc3LTEzLTYK4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV
4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCVCuOAgOacrOODoeOD
vOODq+OBruOBlOS4jeimgeOBquaWueOBq+OBr+Wkp+WkieOBlOi/t+aDkeOCkuOBiuOBi+OBkeOB
hOOBn+OBl+OBvuOBl+OBn+OAggrjgIDkuIvoqJjjgqLjg4njg6zjgrnjgojjgorjgIHjgYrmiYvn
tprjgY3jgpLjgYrpoZjjgYTjgYTjgZ/jgZfjgb7jgZnjgIIK44CA4pSX44CAaHR0cHM6Ly9kZWNv
Ym9jby1mYy5qcC9tYWlsLwrilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEK
