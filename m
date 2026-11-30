Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055046;
	b=Dom+DbJgk9mSdsNA3KF9RBR+F+tm7OJmMnSMRaXFewYkG/hQR5GppCGWThOHJnflR1E/
	 XjGOePggCA2hbkKcIVVlPftzyVw3U94brg3lcxpUk/90NOBImmNk/DKrCpI1dpfn/54Fm
	 IXkbAFtYLoJc1jPR/74oV/CZu4Z27ctPaBS1pWlGYwh/DPcOYMuwVm3WxuMP+bV9SKhuk
	 +hoLYjNYYs1/48dKoPxnAeOCjhy54u9/vq+ZeJP+sFCvwwL8ZEO/DrLx+I/DF2emf94nu
	 25SLkPBCsvfStNfWSbKzddFG2RbwkC6onFVDTgjQHnG8+AnvyJVACiX/IdYXq8sbOYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055046;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BgGc00PAYQ1DB09Ha2WfTebYYTt6oGnU7wIGDEjinlk=;
	b=UmH5zbIs1l8yZjM0eTtOCy8HPIYWsHdqNeRVgi+sCuATOwAp7Ia7YlDb6Q5qG08s8yZM
	 OOMBRHOXKOaMXiFLf9bkyp6jacauiO+fjMQeI5CSHl/HTWNbqDbUhxNBh2vjrSTiDnken
	 EZXHnakr1RCpJXdYEzatYbQgNUoRpuI2bGditcuGUreUXmlHOcAWadmHCF39GmRjwqTG0
	 Z5sTdp8/VT3+XZLL2BjyIW3b6aa+fndarvdxsrezKMwDb9niQ3TtZneNTXFiA8+0YVpGB
	 iu5hwwJQE6x35oEx2oY7u5b+XT6bDM+TWX+fyn0/R6yBnXTy35c01N288VxOSSwBTFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+HL8c1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18015606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+HL8c1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96BAC1F0089F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055045;
	bh=BgGc00PAYQ1DB09Ha2WfTebYYTt6oGnU7wIGDEjinlk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=A+HL8c1dy4ZYK2p3PmWGyGyC8FPJmP9MmE1vEFMUc6BbF2Yf7kZhBU9koFG0uSpb0
	 kpN2cW33HkwHevxG0kuqpZsPn/x1ov8/HIfThZgV2wyxO3uoMQBj8hkcUD97yOjgl7
	 Coj4W0DHkuoN2cfPGwmb/Kc77lpF36CDt0E0xS6XjKoI0RIxK7KeBWieCB5K4gSYno
	 3/oKpu8njT9GPMhMp6WpeMS9888qZKchp9kpUqziUTWL392O2cBU0VnxlY3hCNM8S1
	 MhBqHSo3iirLlFajP8UIPUxbo46tk0JfyoUdZH5KCPuaf49O2+cH8xMGVMCdzVLNUV
	 +o6GwnH51U4Xw==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c506a231b88so1409252066b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:10:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEB/Mod7yDHRnpw6xNsal/L6KJfq4oIpUHZ+azxK7V4bdwifhfGhgVJ7f3SD8IC+ZOlGBe4RfE7hkTPhbs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PBnRC/MyA1vZ6O8tz44qn+tnRbQgP9I6CAG+jqewwM7pWnzm2
	gllzbO9cBGgdmilm5PA46QmhGZwDAI/+q6jaoGjR7dJqN2hkMT2Y/E4INsnsUkPw/RkXjae23LR
	x4/mrGxxCJ8h44HxZTlsH4NwGVHKKgZkZBElsvTSfRA==
X-Received: by 2002:a17:907:d48c:b0:c51:bcdc:15ba with SMTP id
 a640c23a62f3a-c51bcdc16d2mr1248876766b.43.1796055044475; Mon, 30 Nov 2026
 08:10:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <939710bc5e908b4e30d86aecacfca0524ef11d6e.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <939710bc5e908b4e30d86aecacfca0524ef11d6e.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:10:32 -0800
X-Gmail-Original-Message-ID: <CACePvbWPEbNZFJiph670Vqr7ZfEqFitg5O=9ZcRk+=2yz9jm9g@mail.gmail.com>
X-Gm-Features: Aa3M54qSU8JY7kd9PpgNqAZKJpgli6l0atzp5sfjHZWesBoJoW7m67H-Ivngrm4
Message-ID: <CACePvbWPEbNZFJiph670Vqr7ZfEqFitg5O=9ZcRk+=2yz9jm9g@mail.gmail.com>
Subject: Re: [PATCH v5 15/19] lib/plist.c: remove requeue function
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Kairui Song <kasong@tencent.com>, Jihan LIN <linjh22s@gmail.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Thomas Gleixner <tglx@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 6:19=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> From: Kairui Song <kasong@tencent.com>
>
> Now the last user of plist requeue is gone, this function can be
> removed.
>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>

Acked-by: Chris Li <chrisl@kernel.org>

Chris

> ---
>  include/linux/plist.h |  2 --
>  lib/plist.c           | 71 -------------------------------------------
>  2 files changed, 73 deletions(-)
>
> diff --git a/include/linux/plist.h b/include/linux/plist.h
> index 16cf4355b5c1..73d359c1a053 100644
> --- a/include/linux/plist.h
> +++ b/include/linux/plist.h
> @@ -132,8 +132,6 @@ static inline void plist_node_init(struct plist_node =
*node, int prio)
>  extern void plist_add(struct plist_node *node, struct plist_head *head);
>  extern void plist_del(struct plist_node *node, struct plist_head *head);
>
> -extern void plist_requeue(struct plist_node *node, struct plist_head *he=
ad);
> -
>  /**
>   * plist_for_each - iterate over the plist
>   * @pos:       the type * to use as a loop counter
> diff --git a/lib/plist.c b/lib/plist.c
> index b0273533c04d..b05ae7ffea87 100644
> --- a/lib/plist.c
> +++ b/lib/plist.c
> @@ -142,65 +142,6 @@ void plist_del(struct plist_node *node, struct plist=
_head *head)
>         plist_check_head(head);
>  }
>
> -/**
> - * plist_requeue - Requeue @node at end of same-prio entries.
> - *
> - * This is essentially an optimized plist_del() followed by
> - * plist_add().  It moves an entry already in the plist to
> - * after any other same-priority entries.
> - *
> - * @node:      &struct plist_node pointer - entry to be moved
> - * @head:      &struct plist_head pointer - list head
> - */
> -void plist_requeue(struct plist_node *node, struct plist_head *head)
> -{
> -       struct plist_node *iter;
> -       struct list_head *node_next =3D &head->node_list;
> -
> -       plist_check_head(head);
> -       BUG_ON(plist_head_empty(head));
> -       BUG_ON(plist_node_empty(node));
> -
> -       if (node =3D=3D plist_last(head))
> -               return;
> -
> -       iter =3D plist_next(node);
> -
> -       if (node->prio !=3D iter->prio)
> -               return;
> -
> -       plist_del(node, head);
> -
> -       /*
> -        * After plist_del(), iter is the replacement of the node.  If th=
e node
> -        * was on prio_list, take shortcut to find node_next instead of l=
ooping.
> -        *
> -        * prio_list is a headless ring, so from the LAST bucket ->next w=
raps
> -        * round to the first one; in that case node_next is the list hea=
d.
> -        */
> -       if (!list_empty(&iter->prio_list)) {
> -               struct plist_node *first =3D plist_first(head);
> -
> -               if (iter->prio_list.next =3D=3D &first->prio_list)
> -                       goto queue;
> -               iter =3D list_entry(iter->prio_list.next, struct plist_no=
de,
> -                                 prio_list);
> -               node_next =3D &iter->node_list;
> -               goto queue;
> -       }
> -
> -       plist_for_each_continue(iter, head) {
> -               if (node->prio !=3D iter->prio) {
> -                       node_next =3D &iter->node_list;
> -                       break;
> -               }
> -       }
> -queue:
> -       list_add_tail(&node->node_list, node_next);
> -
> -       plist_check_head(head);
> -}
> -
>  #ifdef CONFIG_DEBUG_PLIST
>  #include <linux/sched.h>
>  #include <linux/sched/clock.h>
> @@ -238,14 +179,6 @@ static void __init plist_test_check(int nr_expect)
>         BUG_ON(prio_pos->prio_list.next !=3D &first->prio_list);
>  }
>
> -static void __init plist_test_requeue(struct plist_node *node)
> -{
> -       plist_requeue(node, &test_head);
> -
> -       if (node !=3D plist_last(&test_head))
> -               BUG_ON(node->prio =3D=3D plist_next(node)->prio);
> -}
> -
>  static int  __init plist_test(void)
>  {
>         int nr_expect =3D 0, i, loop;
> @@ -269,10 +202,6 @@ static int  __init plist_test(void)
>                         nr_expect--;
>                 }
>                 plist_test_check(nr_expect);
> -               if (!plist_node_empty(test_node + i)) {
> -                       plist_test_requeue(test_node + i);
> -                       plist_test_check(nr_expect);
> -               }
>         }
>
>         for (i =3D 0; i < ARRAY_SIZE(test_node); i++) {
